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
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp3 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp16 := (TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp22 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp23 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp25 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp26 := (TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp31 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp32 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp37 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp38 := (TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp40 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp41 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))
private noncomputable abbrev sp45 := (TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp46 := (TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension (TopologyByExample.MisraSparse.EnumeratedLimit)
private noncomputable abbrev sp48 := (TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp50 := (TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp52 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp53 := (TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp54 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp55 := (TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp56 := (TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp57 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace
private noncomputable abbrev sp60 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := (TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.MisraE0)
private noncomputable abbrev sp65 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact781 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp23)) :=
  propLogic26 _ _ _ Shared03.fact784 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact777 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp23)) :=
  propLogic26 _ _ _ Shared03.fact785 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact775 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact786 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact779 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : T2Space TopologyByExample.MisraE0 := inferInstance
private theorem fact8 : T1Space TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
private theorem fact10 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact11 : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
private theorem fact12 : ¬(AlexandrovDiscrete TopologyByExample.MisraE0) :=
  propLogic2 _ _ _ fact8 fact11 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact13 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic32 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : TopologyByExample.TDSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact15 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0) :=
  propLogic12 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact16 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact17 : TopologyByExample.KCSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MisraE0)))
private theorem fact18 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact19 : T0Space TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact20 : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
private theorem fact21 : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact20 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact22 : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogic8 _ _ _ fact19 fact21 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
private theorem fact23 : ¬(PrespectralSpace TopologyByExample.MisraE0) :=
  propLogic6 _ _ _ fact17 fact22 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact24 : ¬(TopologyByExample.BSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact25 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic32 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact26 : ¬(TopologyByExample.CSpace TopologyByExample.MisraE0) :=
  propLogic12 _ _ _ fact14 fact12 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact27 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic32 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact28 : TopologyByExample.SoberSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact29 : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogic6 _ _ _ fact19 fact20 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
private theorem fact30 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic34 _ _ _ fact7 fact29 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MisraE0)))
private theorem fact31 : ¬(LocallyCompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact32 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0) :=
  propLogic11 _ _ _ fact28 fact31 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact33 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact34 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
private theorem fact35 : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact36 : ¬(CompactSpace (sp23)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact37 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact38 : ¬(PrespectralSpace (sp23)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact770 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0) :=
  propLogic4 _ _ fact35 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact42 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic32 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact43 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.MisraE0.not_countableChainCondition
private theorem fact44 : ¬(TopologyByExample.DyadicSpace TopologyByExample.MisraE0) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.MisraE0)))
private theorem fact45 : ¬(Finite TopologyByExample.MisraE0) :=
  propLogic94 _ _ _ fact7 fact44 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.MisraE0)))
private theorem fact46 : ¬(Finite (sp23)) :=
  propLogic32 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact47 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.MisraE0) :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MisraE0)))
private theorem fact48 : ¬(Countable TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact49 : ¬(Countable (sp23)) :=
  propLogic32 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : TopologyByExample.PSpace TopologyByExample.MisraE0 := inferInstance
private theorem fact51 : ¬(FirstCountableTopology TopologyByExample.MisraE0) :=
  propLogic95 _ _ _ _ fact50 fact8 fact11 (fun _ _ _ ↦ «conditional_rule.p-space-first-countable-discrete» (X := (TopologyByExample.MisraE0)))
private theorem fact52 : ¬(FirstCountableTopology (sp23)) :=
  propLogic32 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(SecondCountableTopology TopologyByExample.MisraE0) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.MisraE0)))
private theorem fact54 : ¬(SecondCountableTopology (sp23)) :=
  propLogic32 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(BaireSpace (sp23)) :=
  propLogic26 _ _ _ Shared03.fact769 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : T0Space (sp23) :=
  propLogic29 _ _ _ fact19 Shared03.fact782 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : TopologyByExample.TDSpace (sp35) :=
  propLogic29 _ _ _ fact14 Shared02.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact58 : ¬(T1Space (sp35)) :=
  propLogic26 _ _ _ Shared02.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact59 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact857 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact60 : ¬(T2Space (sp35)) :=
  propLogic26 _ _ _ Shared02.fact870 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact61 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact850 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact871 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact63 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact64 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic32 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic32 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic32 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact69 : ¬(CompactSpace (sp35)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact70 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(PrespectralSpace (sp35)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact838 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic32 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(Finite (sp35)) :=
  propLogic32 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(Countable (sp35)) :=
  propLogic32 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(FirstCountableTopology (sp35)) :=
  propLogic32 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(SecondCountableTopology (sp35)) :=
  propLogic32 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(BaireSpace (sp35)) :=
  propLogic26 _ _ _ Shared02.fact832 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : T0Space (sp35) :=
  propLogic29 _ _ _ fact19 Shared02.fact867 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : TopologyByExample.TDSpace (sp31) :=
  propLogic71 _ _ _ fact14 Shared00.fact763 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact82 : ¬(T1Space (sp31)) :=
  propLogic70 _ _ _ Shared00.fact766 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact83 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic70 _ _ _ Shared00.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact84 : ¬(T2Space (sp31)) :=
  propLogic70 _ _ _ Shared00.fact768 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact85 : TopologyByExample.DSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact86 : TopologyByExample.DSpace (sp31) :=
  propLogic71 _ _ _ fact85 Shared00.fact744 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic70 _ _ _ Shared00.fact769 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic70 _ _ _ Shared00.fact760 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact89 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic69 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic69 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact93 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact94 : ¬(CompactSpace (sp31)) :=
  propLogic69 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact95 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact96 : ¬(PrespectralSpace (sp31)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact97 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic70 _ _ _ Shared00.fact734 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic69 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact100 : ¬(Finite (sp31)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact101 : ¬(Countable (sp31)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact102 : ¬(FirstCountableTopology (sp31)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact103 : ¬(SecondCountableTopology (sp31)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact104 : ¬(BaireSpace (sp31)) :=
  propLogic70 _ _ _ Shared00.fact731 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact105 : T0Space (sp31) :=
  propLogic71 _ _ _ fact19 Shared00.fact764 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact106 : TopologyByExample.TDSpace (sp37) :=
  propLogic71 _ _ _ fact14 Shared03.fact420 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact107 : T1Space (sp37) :=
  propLogic71 _ _ _ fact8 Shared00.fact717 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic70 _ _ _ Shared00.fact704 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact109 : ¬(T2Space (sp37)) :=
  propLogic70 _ _ _ Shared00.fact719 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact110 : TopologyByExample.DSpace (sp37) :=
  propLogic71 _ _ _ fact85 Shared03.fact399 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact111 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact427 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact417 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact114 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic69 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic69 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(CompactSpace (sp37)) :=
  propLogic69 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(PrespectralSpace (sp37)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact394 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic69 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(Finite (sp37)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(Countable (sp37)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(FirstCountableTopology (sp37)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(SecondCountableTopology (sp37)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(BaireSpace (sp37)) :=
  propLogic70 _ _ _ Shared03.fact390 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : T0Space (sp37) :=
  propLogic71 _ _ _ fact19 Shared03.fact423 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : TopologyByExample.TDSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact288 Shared02.fact348 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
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
private theorem fact133 : ¬(T1Space (sp39)) :=
  have _h253 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact349 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h258 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h259 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ Shared02.fact344 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact135 : ¬(T2Space (sp39)) :=
  have _h262 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h263 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact350 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact136 : TopologyByExample.DSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact309 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact137 : TopologyByExample.SoberSpace (sp39) :=
  propLogic19 _ _ _ Shared02.fact304 Shared03.fact975 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact138 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic5 _ _ fact137 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp39)))
private theorem fact139 : ¬(AlexandrovDiscrete (sp39)) :=
  have _h272 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h273 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact285 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  have _h276 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h277 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic38 _ _ _ _ _ Shared02.fact314 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp39)) :=
  have _h280 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h281 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact290 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp39)) :=
  have _h284 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h285 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact289 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact143 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  have _h288 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h289 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact305 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact144 : ¬(CompactSpace (sp39)) :=
  have _h292 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h293 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact298 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact145 : ¬(LocallyCompactSpace (sp39)) :=
  have _h296 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h297 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ Shared02.fact302 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact146 : ¬(PrespectralSpace (sp39)) :=
  have _h300 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h301 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact303 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact147 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  have _h304 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h305 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ _ _ Shared03.fact981 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  have _h308 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h309 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact313 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h312 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h313 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact320 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact150 : ¬(Finite (sp39)) :=
  have _h316 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h317 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact311 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact151 : ¬(Countable (sp39)) :=
  have _h320 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h321 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact308 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact152 : ¬(FirstCountableTopology (sp39)) :=
  have _h324 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic16 _ _ Shared02.fact312 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact153 : ¬(SecondCountableTopology (sp39)) :=
  have _h327 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic16 _ _ Shared02.fact315 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact154 : ¬(BaireSpace (sp39)) :=
  have _h330 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h331 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic45 _ _ _ _ _ _ _ Shared02.fact293 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact155 : T0Space (sp39) :=
  propLogic19 _ _ _ Shared02.fact316 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact156 : TopologyByExample.TDSpace (sp40) :=
  propLogic37 _ _ _ Shared02.fact288 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact157 : T1Space (sp40) :=
  propLogic37 _ _ _ Shared02.fact287 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h341
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h340 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h342 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic63 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact160 : ¬(T2Space (sp40)) :=
  have _h345 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h346 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact161 : TopologyByExample.DSpace (sp40) :=
  propLogic37 _ _ _ Shared02.fact309 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact162 : TopologyByExample.SoberSpace (sp40) :=
  propLogic37 _ _ _ Shared02.fact304 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact163 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic5 _ _ fact162 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp40)))
private theorem fact164 : ¬(AlexandrovDiscrete (sp40)) :=
  have _h355 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h356 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact165 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  have _h359 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h360 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic66 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact166 : ¬(TopologyByExample.BSpace (sp40)) :=
  have _h363 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h364 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact167 : ¬(TopologyByExample.CSpace (sp40)) :=
  have _h367 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact168 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  have _h371 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h372 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ Shared02.fact305 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact169 : ¬(CompactSpace (sp40)) :=
  have _h375 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ Shared02.fact298 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact170 : ¬(LocallyCompactSpace (sp40)) :=
  have _h379 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic97 _ _ _ Shared02.fact302 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact171 : ¬(PrespectralSpace (sp40)) :=
  have _h383 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h384 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ Shared02.fact303 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact172 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  have _h387 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic96 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  have _h391 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h392 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact174 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h395 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h396 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact175 : ¬(Finite (sp40)) :=
  have _h399 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact176 : ¬(Countable (sp40)) :=
  have _h403 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact177 : ¬(FirstCountableTopology (sp40)) :=
  have _h407 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic16 _ _ Shared02.fact312 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact178 : ¬(SecondCountableTopology (sp40)) :=
  have _h410 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic16 _ _ Shared02.fact315 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact179 : ¬(BaireSpace (sp40)) :=
  have _h413 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  have _h414 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic98 _ _ _ _ _ _ _ Shared02.fact293 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact180 : T0Space (sp40) :=
  propLogic37 _ _ _ Shared02.fact316 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact181 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic28 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty TopologyByExample.MisraE0 := by
  have h422 : Nonempty TopologyByExample.MisraE0 := inferInstance
  exact h422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nonempty (sp23) := by
  have h423 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h423
  have h421 : Nonempty (sp23) := inferInstance
  exact h421
private theorem fact184 : ¬(T1Space (sp11)) :=
  have _h424 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact185 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h427 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact186 : ¬(T2Space (sp11)) :=
  have _h430 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact187 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic28 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact188 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic28 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact189 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact190 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic28 _ _ fact13 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact191 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic28 _ _ fact16 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact192 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic28 _ _ fact25 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact193 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic28 _ _ fact27 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact194 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic28 _ _ fact33 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact195 : CompactSpace (sp11) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact196 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic28 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact197 : ¬(PrespectralSpace (sp11)) :=
  propLogic28 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact198 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic28 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact199 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic28 _ _ fact41 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact200 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h459 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact201 : ¬(Finite (sp11)) :=
  propLogic28 _ _ fact46 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact202 : ¬(Countable (sp11)) :=
  propLogic28 _ _ fact49 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact203 : ¬(FirstCountableTopology (sp11)) :=
  propLogic28 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact204 : ¬(SecondCountableTopology (sp11)) :=
  propLogic28 _ _ fact54 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact205 : ¬(BaireSpace (sp11)) :=
  propLogic28 _ _ fact55 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact206 : T0Space (sp11) :=
  propLogic30 _ _ fact56 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact207 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact780 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact208 : ¬(T1Space (sp60)) :=
  propLogic35 _ _ _ Shared03.fact783 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact209 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic35 _ _ _ Shared00.fact1034 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact210 : ¬(T2Space (sp60)) :=
  propLogic35 _ _ _ Shared00.fact1040 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact211 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact438 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact213 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact482 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact214 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact215 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact216 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact217 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact218 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact219 : ¬(CompactSpace (sp60)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact220 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact221 : ¬(PrespectralSpace (sp60)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact222 : TopologyByExample.CoherentSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact223 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic72 _ _ _ fact222 Shared03.fact1048 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact226 : ¬(Finite (sp60)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact227 : ¬(Countable (sp60)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact228 : ¬(FirstCountableTopology (sp60)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact229 : ¬(SecondCountableTopology (sp60)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact230 : ¬(BaireSpace (sp60)) :=
  propLogic35 _ _ _ Shared03.fact767 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact231 : T0Space (sp60) :=
  propLogic72 _ _ _ fact19 Shared03.fact480 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact232 : TopologyByExample.TDSpace (sp61) :=
  propLogic72 _ _ _ fact14 Shared03.fact350 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact233 : ¬(T1Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact515 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact234 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact693 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact235 : ¬(T2Space (sp61)) :=
  propLogic35 _ _ _ Shared03.fact704 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact236 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact333 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact347 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact238 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact239 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact240 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact242 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact243 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : ¬(CompactSpace (sp61)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact245 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : ¬(PrespectralSpace (sp61)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact247 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic72 _ _ _ fact222 Shared03.fact322 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact248 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact249 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact250 : ¬(Finite (sp61)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact251 : ¬(Countable (sp61)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact252 : ¬(FirstCountableTopology (sp61)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact253 : ¬(SecondCountableTopology (sp61)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact254 : ¬(BaireSpace (sp61)) :=
  propLogic35 _ _ _ Shared03.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact255 : T0Space (sp61) :=
  propLogic72 _ _ _ fact19 Shared03.fact346 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact256 : TopologyByExample.TDSpace (sp41) :=
  propLogic72 _ _ _ fact14 Shared01.fact410 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact257 : ¬(T1Space (sp41)) :=
  propLogic35 _ _ _ Shared01.fact412 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact258 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic35 _ _ _ Shared01.fact405 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact259 : ¬(T2Space (sp41)) :=
  propLogic35 _ _ _ Shared01.fact413 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact260 : TopologyByExample.DSpace (sp41) :=
  propLogic72 _ _ _ fact85 Shared01.fact402 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact261 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic35 _ _ _ Shared01.fact414 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact262 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic35 _ _ _ Shared01.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact263 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact265 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact266 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact267 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact268 : ¬(CompactSpace (sp41)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact269 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact270 : ¬(PrespectralSpace (sp41)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact271 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic72 _ _ _ fact222 Shared01.fact398 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact274 : ¬(Finite (sp41)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact275 : ¬(Countable (sp41)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact276 : ¬(FirstCountableTopology (sp41)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact277 : ¬(SecondCountableTopology (sp41)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact278 : ¬(BaireSpace (sp41)) :=
  propLogic35 _ _ _ Shared01.fact396 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact279 : T0Space (sp41) :=
  propLogic72 _ _ _ fact19 Shared01.fact411 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact280 : TopologyByExample.TDSpace (sp65) :=
  propLogic29 _ _ _ fact14 Shared03.fact419 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact281 : T1Space (sp65) :=
  propLogic29 _ _ _ fact8 Shared03.fact386 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact651 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact283 : ¬(T2Space (sp65)) :=
  propLogic26 _ _ _ Shared02.fact666 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact284 : TopologyByExample.DSpace (sp65) :=
  propLogic29 _ _ _ fact85 Shared03.fact398 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic26 _ _ _ Shared03.fact415 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic26 _ _ _ Shared03.fact416 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic26 _ _ _ Shared02.fact606 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact288 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact655 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact615 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact614 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact291 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact292 : ¬(CompactSpace (sp65)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact293 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact294 : ¬(PrespectralSpace (sp65)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact295 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic29 _ _ _ fact222 Shared01.fact208 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic26 _ _ _ Shared02.fact671 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact298 : ¬(Finite (sp65)) :=
  propLogic26 _ _ _ Shared02.fact647 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact299 : ¬(Countable (sp65)) :=
  propLogic32 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact300 : ¬(FirstCountableTopology (sp65)) :=
  propLogic32 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact301 : ¬(SecondCountableTopology (sp65)) :=
  propLogic32 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : ¬(BaireSpace (sp65)) :=
  propLogic26 _ _ _ Shared03.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact303 : T0Space (sp65) :=
  propLogic29 _ _ _ fact19 Shared03.fact422 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic28 _ _ fact207 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (sp60) := by
  have h671 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h671
  have h670 : Nonempty (sp60) := inferInstance
  exact h670
private theorem fact306 : ¬(T1Space (sp34)) :=
  have _h672 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h675 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact308 : ¬(T2Space (sp34)) :=
  have _h678 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact309 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic28 _ _ fact211 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic28 _ _ fact212 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic28 _ _ fact213 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic28 _ _ fact214 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic28 _ _ fact215 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic28 _ _ fact216 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic28 _ _ fact217 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact316 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic28 _ _ fact218 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact317 : CompactSpace (sp34) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact318 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic28 _ _ fact220 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact319 : ¬(PrespectralSpace (sp34)) :=
  propLogic28 _ _ fact221 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact320 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic30 _ _ fact223 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic28 _ _ fact224 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h707 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact323 : ¬(Finite (sp34)) :=
  propLogic28 _ _ fact226 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact324 : ¬(Countable (sp34)) :=
  propLogic28 _ _ fact227 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact325 : ¬(FirstCountableTopology (sp34)) :=
  propLogic28 _ _ fact228 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact326 : ¬(SecondCountableTopology (sp34)) :=
  propLogic28 _ _ fact229 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact327 : ¬(BaireSpace (sp34)) :=
  propLogic28 _ _ fact230 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact328 : T0Space (sp34) :=
  propLogic30 _ _ fact231 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact329 : TopologyByExample.TDSpace (sp43) :=
  propLogic30 _ _ fact280 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (sp65) := by
  have h725 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h725
  have h724 : Nonempty (sp65) := inferInstance
  exact h724
private theorem fact331 : ¬(T1Space (sp43)) :=
  have _h726 : Nonempty (sp65) := condition330
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h729 : Nonempty (sp65) := condition330
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact333 : ¬(T2Space (sp43)) :=
  have _h732 : Nonempty (sp65) := condition330
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact334 : TopologyByExample.DSpace (sp43) :=
  propLogic30 _ _ fact284 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic28 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic28 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic28 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact338 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic28 _ _ fact288 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic28 _ _ fact289 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact340 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic28 _ _ fact290 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact341 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic28 _ _ fact291 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact342 : CompactSpace (sp43) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact343 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic28 _ _ fact293 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact344 : ¬(PrespectralSpace (sp43)) :=
  propLogic28 _ _ fact294 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact345 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic30 _ _ fact295 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic28 _ _ fact296 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h761 : Nonempty (sp65) := condition330
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact348 : ¬(Finite (sp43)) :=
  propLogic28 _ _ fact298 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact349 : ¬(Countable (sp43)) :=
  propLogic28 _ _ fact299 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact350 : ¬(FirstCountableTopology (sp43)) :=
  propLogic28 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact351 : ¬(SecondCountableTopology (sp43)) :=
  propLogic28 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact352 : ¬(BaireSpace (sp43)) :=
  propLogic28 _ _ fact302 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact353 : T0Space (sp43) :=
  propLogic30 _ _ fact303 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact354 : TopologyByExample.TDSpace (sp47) :=
  propLogic30 _ _ Shared02.fact288 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact355 : ¬(T1Space (sp47)) :=
  have _h778 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h781 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact357 : ¬(T2Space (sp47)) :=
  have _h784 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact358 : TopologyByExample.DSpace (sp47) :=
  propLogic30 _ _ Shared02.fact309 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact359 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic30 _ _ Shared02.fact319 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact360 : TopologyByExample.SoberSpace (sp47) :=
  propLogic30 _ _ Shared02.fact304 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic28 _ _ Shared02.fact285 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic28 _ _ Shared02.fact314 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact290 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact289 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact365 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact305 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact366 : CompactSpace (sp47) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact367 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact302 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact368 : ¬(PrespectralSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact303 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact369 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic30 _ _ Shared02.fact295 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact313 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h813 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition131
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact372 : ¬(Finite (sp47)) :=
  propLogic28 _ _ Shared02.fact311 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact373 : ¬(Countable (sp47)) :=
  propLogic28 _ _ Shared02.fact308 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact374 : ¬(FirstCountableTopology (sp47)) :=
  propLogic28 _ _ Shared02.fact312 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact375 : ¬(SecondCountableTopology (sp47)) :=
  propLogic28 _ _ Shared02.fact315 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact376 : ¬(BaireSpace (sp47)) :=
  propLogic28 _ _ Shared02.fact293 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact377 : T0Space (sp47) :=
  propLogic30 _ _ Shared02.fact316 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)))
private theorem fact378 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact34 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact379 : ¬(T1Space (sp25)) :=
  propLogic32 _ _ _ Shared01.fact346 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic32 _ _ _ Shared01.fact340 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact381 : ¬(T2Space (sp25)) :=
  propLogic32 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact334 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact31 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact32 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact385 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic32 _ _ _ Shared02.fact1 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic26 _ _ _ Shared03.fact343 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact389 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact14 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact390 : ¬(CompactSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact391 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact15 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact392 : ¬(PrespectralSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact16 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact393 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic29 _ _ _ Shared02.fact10 Shared03.fact323 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic32 _ _ _ Shared02.fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic32 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact396 : ¬(Finite (sp25)) :=
  propLogic32 _ _ _ Shared02.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact397 : Countable (sp25) :=
  propLogic29 _ _ _ Shared02.fact3 Shared03.fact332 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact398 : ¬(FirstCountableTopology (sp25)) :=
  propLogic32 _ _ _ Shared02.fact0 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact399 : ¬(SecondCountableTopology (sp25)) :=
  propLogic32 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact400 : ¬(BaireSpace (sp25)) :=
  propLogic32 _ _ _ Shared01.fact331 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact401 : T0Space (sp25) :=
  propLogic29 _ _ _ Shared02.fact36 Shared03.fact352 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := (sp59)))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic28 _ _ fact378 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition403 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h879 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h879
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition404 : Nonempty (sp25) := by
  have h880 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition403
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h880
  have h878 : Nonempty (sp25) := inferInstance
  exact h878
private theorem fact405 : ¬(T1Space (sp12)) :=
  have _h881 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact406 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h884 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact407 : ¬(T2Space (sp12)) :=
  have _h887 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact408 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic28 _ _ fact382 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact409 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic28 _ _ fact383 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact410 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic28 _ _ fact384 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact411 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic28 _ _ fact385 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic28 _ _ fact386 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact413 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic28 _ _ fact387 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact414 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic28 _ _ fact388 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact415 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic28 _ _ fact389 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact416 : CompactSpace (sp12) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact417 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic28 _ _ fact391 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact418 : ¬(PrespectralSpace (sp12)) :=
  propLogic28 _ _ fact392 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact419 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic30 _ _ fact393 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact420 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic28 _ _ fact394 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact421 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h916 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact422 : ¬(Finite (sp12)) :=
  propLogic28 _ _ fact396 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact423 : Countable (sp12) :=
  propLogic30 _ _ fact397 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact424 : ¬(FirstCountableTopology (sp12)) :=
  propLogic28 _ _ fact398 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact425 : ¬(SecondCountableTopology (sp12)) :=
  propLogic28 _ _ fact399 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact426 : ¬(BaireSpace (sp12)) :=
  propLogic28 _ _ fact400 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact427 : T0Space (sp12) :=
  propLogic30 _ _ fact401 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact428 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic72 _ _ _ Shared03.fact897 Shared03.fact321 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact429 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic25 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact430 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic28 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact431 : ¬(T1Space (sp8)) :=
  have _h937 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact432 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h940 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact433 : ¬(T2Space (sp8)) :=
  have _h943 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact434 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic28 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact435 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic28 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact436 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic28 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic27 _ _ fact13 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic33 _ _ _ fact16 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic28 _ _ fact25 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic28 _ _ fact27 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact441 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic28 _ _ fact33 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact442 : ¬(CompactSpace (sp8)) :=
  propLogic28 _ _ fact36 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact443 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic28 _ _ fact37 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact444 : ¬(PrespectralSpace (sp8)) :=
  propLogic28 _ _ fact38 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact445 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic28 _ _ fact39 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact446 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic28 _ _ fact41 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact447 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h972 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact448 : ¬(Finite (sp8)) :=
  propLogic28 _ _ fact46 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact449 : ¬(Countable (sp8)) :=
  propLogic28 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact450 : ¬(FirstCountableTopology (sp8)) :=
  propLogic28 _ _ fact52 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact451 : ¬(SecondCountableTopology (sp8)) :=
  propLogic28 _ _ fact54 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact452 : BaireSpace (sp8) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact453 : T0Space (sp8) :=
  propLogic30 _ _ fact56 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact454 : TopologyByExample.TDSpace (sp16) :=
  propLogic71 _ _ _ fact14 Shared03.fact554 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact455 : ¬(T1Space (sp16)) :=
  propLogic70 _ _ _ Shared03.fact557 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic70 _ _ _ Shared03.fact542 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact457 : ¬(T2Space (sp16)) :=
  propLogic70 _ _ _ Shared03.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic70 _ _ _ Shared03.fact538 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic70 _ _ _ Shared03.fact559 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic70 _ _ _ Shared03.fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic69 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic69 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(CompactSpace (sp16)) :=
  propLogic69 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : ¬(PrespectralSpace (sp16)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic70 _ _ _ Shared03.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic69 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(Finite (sp16)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(Countable (sp16)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : ¬(FirstCountableTopology (sp16)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : ¬(SecondCountableTopology (sp16)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : BaireSpace TopologyByExample.MisraE0 :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact477 : BaireSpace (sp16) :=
  propLogic71 _ _ _ fact476 Shared03.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : T0Space (sp16) :=
  propLogic71 _ _ _ fact19 Shared03.fact555 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : TopologyByExample.TDSpace (sp32) :=
  propLogic71 _ _ _ fact14 Shared00.fact840 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact480 : ¬(T1Space (sp32)) :=
  propLogic70 _ _ _ Shared00.fact842 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic70 _ _ _ Shared00.fact837 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact482 : ¬(T2Space (sp32)) :=
  propLogic70 _ _ _ Shared00.fact843 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact483 : TopologyByExample.DSpace (sp32) :=
  propLogic71 _ _ _ fact85 Shared00.fact835 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact484 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic70 _ _ _ Shared00.fact844 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact485 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic70 _ _ _ Shared00.fact839 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact486 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact487 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact488 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic69 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic69 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact490 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact491 : ¬(CompactSpace (sp32)) :=
  propLogic69 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact492 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(PrespectralSpace (sp32)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic70 _ _ _ Shared00.fact829 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic69 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : ¬(Finite (sp32)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : ¬(Countable (sp32)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(FirstCountableTopology (sp32)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact500 : ¬(SecondCountableTopology (sp32)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact501 : BaireSpace (sp32) :=
  propLogic71 _ _ _ fact476 Shared00.fact828 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : T0Space (sp32) :=
  propLogic71 _ _ _ fact19 Shared00.fact841 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : TopologyByExample.TDSpace (sp38) :=
  propLogic71 _ _ _ fact14 Shared03.fact671 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : T1Space (sp38) :=
  propLogic71 _ _ _ fact8 Shared03.fact674 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic70 _ _ _ Shared03.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(T2Space (sp38)) :=
  propLogic70 _ _ _ Shared03.fact675 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : TopologyByExample.DSpace (sp38) :=
  propLogic71 _ _ _ fact85 Shared03.fact657 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic70 _ _ _ Shared03.fact676 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic70 _ _ _ Shared03.fact669 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic69 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic69 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic69 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic69 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic69 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(CompactSpace (sp38)) :=
  propLogic69 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic69 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(PrespectralSpace (sp38)) :=
  propLogic69 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic70 _ _ _ Shared03.fact645 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic69 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic69 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(Finite (sp38)) :=
  propLogic69 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(Countable (sp38)) :=
  propLogic69 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(FirstCountableTopology (sp38)) :=
  propLogic69 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : ¬(SecondCountableTopology (sp38)) :=
  propLogic69 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : BaireSpace (sp38) :=
  propLogic71 _ _ _ fact476 Shared03.fact643 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : T0Space (sp38) :=
  propLogic71 _ _ _ fact19 Shared03.fact673 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic26 _ _ _ Shared03.fact801 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact528 : ¬(T1Space (sp36)) :=
  propLogic26 _ _ _ Shared03.fact805 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic26 _ _ _ Shared03.fact798 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact530 : ¬(T2Space (sp36)) :=
  propLogic26 _ _ _ Shared03.fact807 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact531 : TopologyByExample.DSpace (sp36) :=
  propLogic29 _ _ _ fact85 Shared03.fact795 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact532 : TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0 :=
  propLogic5 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact533 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic29 _ _ _ fact532 Shared03.fact808 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact534 : TopologyByExample.SoberSpace (sp36) :=
  propLogic29 _ _ _ fact28 Shared03.fact800 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact535 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic32 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact536 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic32 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic32 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic32 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact539 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact540 : ¬(CompactSpace (sp36)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact541 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact542 : ¬(PrespectralSpace (sp36)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact543 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic26 _ _ _ Shared03.fact791 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact544 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact545 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic32 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact546 : ¬(Finite (sp36)) :=
  propLogic32 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact547 : ¬(Countable (sp36)) :=
  propLogic32 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact548 : ¬(FirstCountableTopology (sp36)) :=
  propLogic32 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact549 : ¬(SecondCountableTopology (sp36)) :=
  propLogic32 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact550 : BaireSpace (sp36) :=
  propLogic29 _ _ _ fact476 Shared03.fact789 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact551 : T0Space (sp36) :=
  propLogic29 _ _ _ fact19 Shared03.fact803 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact552 : TopologyByExample.TDSpace (sp50) :=
  propLogic19 _ _ _ fact14 Shared02.fact348 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact553 : ¬(T1Space (sp50)) :=
  have _h1185 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1186 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact349 («conditional_rule.product-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact554 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1189 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1190 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ Shared02.fact344 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact555 : ¬(T2Space (sp50)) :=
  have _h1193 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1194 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact350 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact556 : TopologyByExample.DSpace (sp50) :=
  propLogic19 _ _ _ fact85 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact557 : TopologyByExample.SoberSpace (sp50) :=
  propLogic19 _ _ _ fact28 Shared03.fact975 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact558 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic5 _ _ fact557 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1203 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1204 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact12 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1207 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic38 _ _ _ _ _ fact15 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1211 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact24 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact562 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1215 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1216 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact26 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact563 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  have _h1219 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact564 : ¬(CompactSpace (sp50)) :=
  have _h1223 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact565 : ¬(LocallyCompactSpace (sp50)) :=
  have _h1227 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact566 : ¬(PrespectralSpace (sp50)) :=
  have _h1231 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact567 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1235 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ _ _ Shared03.fact981 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1239 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact40 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1243 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact22 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact570 : ¬(Finite (sp50)) :=
  have _h1247 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact45 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact571 : ¬(Countable (sp50)) :=
  have _h1251 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1252 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ fact48 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact572 : ¬(FirstCountableTopology (sp50)) :=
  have _h1255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic16 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact573 : ¬(SecondCountableTopology (sp50)) :=
  have _h1258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic16 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact574 : BaireSpace (sp50) :=
  have _h1261 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1262 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic49 _ _ _ _ _ _ _ fact476 Shared03.fact971 Shared03.fact976 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact575 : T0Space (sp50) :=
  propLogic19 _ _ _ fact19 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact576 : TopologyByExample.TDSpace (sp55) :=
  propLogic37 _ _ _ fact14 Shared03.fact48 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact577 : T1Space (sp55) :=
  propLogic37 _ _ _ fact8 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact578 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1271 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic63 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact579 : ¬(T2Space (sp55)) :=
  have _h1275 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact580 : TopologyByExample.DSpace (sp55) :=
  propLogic37 _ _ _ fact85 Shared03.fact41 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact581 : TopologyByExample.SoberSpace (sp55) :=
  propLogic37 _ _ _ fact28 Shared03.fact34 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact582 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic5 _ _ fact581 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact583 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1285 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1286 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact584 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1289 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1290 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic66 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact585 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1293 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1294 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact586 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1297 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact587 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  have _h1301 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1302 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ fact32 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact588 : ¬(CompactSpace (sp55)) :=
  have _h1305 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1306 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ fact35 («conditional_rule.product-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact589 : ¬(LocallyCompactSpace (sp55)) :=
  have _h1309 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1310 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic97 _ _ _ fact31 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact590 : ¬(PrespectralSpace (sp55)) :=
  have _h1313 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1314 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ fact23 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact591 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1317 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1318 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic96 _ _ _ _ _ Shared03.fact37 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h1321 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1322 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1325 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1326 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact594 : ¬(Finite (sp55)) :=
  have _h1329 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1330 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact595 : ¬(Countable (sp55)) :=
  have _h1333 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1334 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact596 : ¬(FirstCountableTopology (sp55)) :=
  have _h1337 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic16 _ _ fact51 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact597 : ¬(SecondCountableTopology (sp55)) :=
  have _h1340 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic16 _ _ fact53 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact598 : BaireSpace (sp55) :=
  have _h1343 : Nonempty TopologyByExample.MisraE0 := condition182
  have _h1344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic62 _ _ _ _ _ _ _ fact476 Shared03.fact33 Shared03.fact35 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact599 : T0Space (sp55) :=
  propLogic37 _ _ _ fact19 Shared03.fact49 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ fact181 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact601 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic17 _ _ fact187 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact602 : ¬(T1Space (sp1)) :=
  propLogic4 _ _ fact601 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact603 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ fact198 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic4 _ _ fact603 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact605 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact606 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h1363 : Nonempty (sp23) := condition183
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp23)))
private theorem fact607 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic16 _ _ fact606 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact608 : ¬(T2Space (sp1)) :=
  propLogic24 _ _ _ fact605 fact607 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact609 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ fact188 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact610 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ fact189 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact611 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ fact190 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic99 _ _ _ fact191 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact613 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ fact192 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact614 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ fact193 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact615 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic17 _ _ fact194 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact616 : CompactSpace (sp1) :=
  propLogic20 _ _ fact195 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact617 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic17 _ _ fact196 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact618 : ¬(PrespectralSpace (sp1)) :=
  propLogic17 _ _ fact197 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact619 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ fact199 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact620 : LocallyPathConnectedSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp11)))
private theorem fact621 : LocallyConnectedSpace (sp1) :=
  propLogic0 _ _ fact620 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact622 : CountablyCompactSpace (sp11) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp23)))
private theorem fact623 : CountablyCompactSpace (sp1) :=
  propLogic20 _ _ fact622 («conditional_rule.closed-extension-countably-compact» (X := (sp11)))
private theorem fact624 : ¬(FirstCountableTopology (sp1)) :=
  propLogic17 _ _ fact203 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact625 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic39 _ _ _ fact623 fact624 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact626 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic39 _ _ _ fact621 fact625 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact627 : ¬(Finite (sp1)) :=
  propLogic17 _ _ fact201 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact628 : ¬(Countable (sp1)) :=
  propLogic17 _ _ fact202 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact629 : ¬(SecondCountableTopology (sp1)) :=
  propLogic17 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact630 : BaireSpace (sp1) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact631 : T0Space (sp1) :=
  propLogic20 _ _ fact206 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact632 : TopologyByExample.TDSpace (sp28) :=
  propLogic30 _ _ fact576 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition633 : Nonempty (sp55) := by
  have h1417 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1417
  have h1418 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1418
  have h1416 : Nonempty (sp55) := inferInstance
  exact h1416
private theorem fact634 : ¬(T1Space (sp28)) :=
  have _h1419 : Nonempty (sp55) := condition633
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact635 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1422 : Nonempty (sp55) := condition633
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact636 : ¬(T2Space (sp28)) :=
  have _h1425 : Nonempty (sp55) := condition633
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact637 : TopologyByExample.DSpace (sp28) :=
  propLogic30 _ _ fact580 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact638 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic30 _ _ fact582 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact639 : TopologyByExample.SoberSpace (sp28) :=
  propLogic30 _ _ fact581 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact640 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic28 _ _ fact583 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact641 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic28 _ _ fact584 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact642 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic28 _ _ fact585 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact643 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic28 _ _ fact586 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact644 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic28 _ _ fact587 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact645 : CompactSpace (sp28) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact646 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic28 _ _ fact589 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact647 : ¬(PrespectralSpace (sp28)) :=
  propLogic28 _ _ fact590 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact648 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic28 _ _ fact591 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact649 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic28 _ _ fact592 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact650 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1454 : Nonempty (sp55) := condition633
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact651 : ¬(Finite (sp28)) :=
  propLogic28 _ _ fact594 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact652 : ¬(Countable (sp28)) :=
  propLogic28 _ _ fact595 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact653 : ¬(FirstCountableTopology (sp28)) :=
  propLogic28 _ _ fact596 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact654 : ¬(SecondCountableTopology (sp28)) :=
  propLogic28 _ _ fact597 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact655 : BaireSpace (sp28) :=
  propLogic30 _ _ fact598 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact656 : T0Space (sp28) :=
  propLogic30 _ _ fact599 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact657 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic28 _ _ fact207 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact658 : ¬(T1Space (sp33)) :=
  have _h1471 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1474 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact660 : ¬(T2Space (sp33)) :=
  have _h1477 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact661 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic28 _ _ fact211 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact662 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic28 _ _ fact212 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact663 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic28 _ _ fact213 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact664 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic27 _ _ fact214 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact665 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic33 _ _ _ fact215 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact666 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic28 _ _ fact216 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact667 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic28 _ _ fact217 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact668 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic28 _ _ fact218 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact669 : ¬(CompactSpace (sp33)) :=
  propLogic28 _ _ fact219 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact670 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic28 _ _ fact220 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact671 : ¬(PrespectralSpace (sp33)) :=
  propLogic28 _ _ fact221 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact672 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic30 _ _ fact223 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact673 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic28 _ _ fact224 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact674 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1506 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact675 : ¬(Finite (sp33)) :=
  propLogic28 _ _ fact226 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact676 : ¬(Countable (sp33)) :=
  propLogic28 _ _ fact227 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact677 : ¬(FirstCountableTopology (sp33)) :=
  propLogic28 _ _ fact228 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact678 : ¬(SecondCountableTopology (sp33)) :=
  propLogic28 _ _ fact229 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact679 : BaireSpace (sp33) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact680 : T0Space (sp33) :=
  propLogic30 _ _ fact231 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact681 : TopologyByExample.TDSpace (sp46) :=
  propLogic29 _ _ _ fact14 Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact682 : ¬(T1Space (sp46)) :=
  propLogic26 _ _ _ Shared03.fact556 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact589 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact684 : ¬(T2Space (sp46)) :=
  propLogic26 _ _ _ Shared03.fact600 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact685 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact537 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact686 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact687 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact551 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact688 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic32 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact689 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact585 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact690 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic32 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact691 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic32 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact692 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact693 : ¬(CompactSpace (sp46)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact694 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact695 : ¬(PrespectralSpace (sp46)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic29 _ _ _ fact222 Shared02.fact172 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact698 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic26 _ _ _ Shared03.fact608 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact699 : ¬(Finite (sp46)) :=
  propLogic26 _ _ _ Shared03.fact586 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact700 : ¬(Countable (sp46)) :=
  propLogic26 _ _ _ Shared03.fact582 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact701 : ¬(FirstCountableTopology (sp46)) :=
  propLogic32 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact702 : ¬(SecondCountableTopology (sp46)) :=
  propLogic26 _ _ _ Shared03.fact547 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact703 : BaireSpace (sp46) :=
  propLogic29 _ _ _ fact476 Shared03.fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact704 : T0Space (sp46) :=
  propLogic29 _ _ _ fact19 Shared03.fact549 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact705 : TopologyByExample.TDSpace (sp42) :=
  propLogic72 _ _ _ fact14 Shared02.fact407 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact706 : ¬(T1Space (sp42)) :=
  propLogic35 _ _ _ Shared02.fact410 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic35 _ _ _ Shared02.fact400 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact708 : ¬(T2Space (sp42)) :=
  propLogic35 _ _ _ Shared02.fact411 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact709 : TopologyByExample.DSpace (sp42) :=
  propLogic72 _ _ _ fact85 Shared02.fact394 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact710 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic35 _ _ _ Shared02.fact412 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact711 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic35 _ _ _ Shared02.fact406 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact712 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact713 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact714 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact715 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact716 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact717 : ¬(CompactSpace (sp42)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact718 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact719 : ¬(PrespectralSpace (sp42)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact720 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic72 _ _ _ fact222 Shared02.fact384 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact723 : ¬(Finite (sp42)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact724 : ¬(Countable (sp42)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact725 : ¬(FirstCountableTopology (sp42)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact726 : ¬(SecondCountableTopology (sp42)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact727 : BaireSpace (sp42) :=
  propLogic72 _ _ _ fact476 Shared02.fact380 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact728 : T0Space (sp42) :=
  propLogic72 _ _ _ fact19 Shared02.fact409 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact729 : TopologyByExample.TDSpace (sp66) :=
  propLogic29 _ _ _ fact14 Shared03.fact670 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact730 : T1Space (sp66) :=
  propLogic29 _ _ _ fact8 Shared03.fact655 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact731 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic26 _ _ _ Shared01.fact252 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact732 : ¬(T2Space (sp66)) :=
  propLogic26 _ _ _ Shared01.fact256 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact733 : TopologyByExample.DSpace (sp66) :=
  propLogic29 _ _ _ fact85 Shared03.fact656 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact734 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic26 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact735 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic26 _ _ _ Shared03.fact668 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact736 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic26 _ _ _ Shared02.fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact737 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic26 _ _ _ Shared02.fact403 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact738 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic26 _ _ _ Shared02.fact377 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact739 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic26 _ _ _ Shared02.fact376 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact740 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic32 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact741 : ¬(CompactSpace (sp66)) :=
  propLogic32 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact742 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic32 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact743 : ¬(PrespectralSpace (sp66)) :=
  propLogic32 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact744 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic29 _ _ _ fact222 Shared02.fact383 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic32 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact746 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic26 _ _ _ Shared01.fact258 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact747 : ¬(Finite (sp66)) :=
  propLogic26 _ _ _ Shared02.fact396 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact748 : ¬(Countable (sp66)) :=
  propLogic26 _ _ _ Shared02.fact392 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact749 : ¬(FirstCountableTopology (sp66)) :=
  propLogic26 _ _ _ Shared03.fact659 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact750 : ¬(SecondCountableTopology (sp66)) :=
  propLogic26 _ _ _ Shared03.fact665 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact751 : BaireSpace (sp66) :=
  propLogic29 _ _ _ fact476 Shared03.fact642 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact752 : T0Space (sp66) :=
  propLogic29 _ _ _ fact19 Shared03.fact672 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (CofiniteTopology ℝ)))
private theorem fact753 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact595 («conditional_rule.sum-t-d» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact754 : ¬(T1Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact804 («conditional_rule.sum-t1» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact797 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact756 : ¬(T2Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact806 («conditional_rule.sum-t2» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact757 : TopologyByExample.DSpace (sp62) :=
  propLogic72 _ _ _ fact85 Shared03.fact755 («conditional_rule.sum-d-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact758 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic72 _ _ _ fact532 Shared03.fact572 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact759 : TopologyByExample.SoberSpace (sp62) :=
  propLogic72 _ _ _ fact28 Shared03.fact571 («conditional_rule.sum-sober» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact760 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact761 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic25 _ _ _ fact15 («conditional_rule.sum-scott» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact762 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic25 _ _ _ fact24 («conditional_rule.sum-b-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact763 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-c-space» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact764 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic25 _ _ _ fact32 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact765 : ¬(CompactSpace (sp62)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact766 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic25 _ _ _ fact31 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact767 : ¬(PrespectralSpace (sp62)) :=
  propLogic25 _ _ _ fact23 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact768 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic72 _ _ _ fact222 Shared02.fact911 («conditional_rule.sum-coherent» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact769 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic25 _ _ _ fact40 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic25 _ _ _ fact22 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact771 : ¬(Finite (sp62)) :=
  propLogic25 _ _ _ fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact772 : ¬(Countable (sp62)) :=
  propLogic25 _ _ _ fact48 («conditional_rule.sum-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact773 : ¬(FirstCountableTopology (sp62)) :=
  propLogic25 _ _ _ fact51 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact774 : ¬(SecondCountableTopology (sp62)) :=
  propLogic25 _ _ _ fact53 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact775 : BaireSpace (sp62) :=
  propLogic72 _ _ _ fact476 Shared02.fact910 («conditional_rule.sum-baire» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact776 : T0Space (sp62) :=
  propLogic72 _ _ _ fact19 Shared03.fact597 («conditional_rule.sum-t0» (X := (TopologyByExample.MisraE0)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact777 : TopologyByExample.TDSpace (sp63) :=
  propLogic20 _ _ fact14 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact778 : ¬(T1Space (sp63)) :=
  have _h1715 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1718 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact780 : ¬(T2Space (sp63)) :=
  have _h1721 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact781 : TopologyByExample.DSpace (sp63) :=
  propLogic20 _ _ fact85 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact782 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic20 _ _ fact532 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact783 : TopologyByExample.SoberSpace (sp63) :=
  propLogic20 _ _ fact28 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic16 _ _ fact12 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.MisraE0)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic99 _ _ _ fact15 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic17 _ _ fact24 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic17 _ _ fact26 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact788 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic17 _ _ fact32 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact789 : ¬(CompactSpace (sp63)) :=
  propLogic17 _ _ fact35 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact790 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic17 _ _ fact31 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact791 : ¬(PrespectralSpace (sp63)) :=
  propLogic17 _ _ fact23 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact792 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic20 _ _ fact222 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic17 _ _ fact40 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1750 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact795 : ¬(Finite (sp63)) :=
  propLogic17 _ _ fact45 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact796 : ¬(Countable (sp63)) :=
  propLogic17 _ _ fact48 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact797 : ¬(FirstCountableTopology (sp63)) :=
  propLogic17 _ _ fact51 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact798 : ¬(SecondCountableTopology (sp63)) :=
  propLogic17 _ _ fact53 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact799 : BaireSpace (sp63) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact800 : T0Space (sp63) :=
  propLogic20 _ _ fact19 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact801 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic17 _ _ fact304 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact802 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic17 _ _ fact309 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact803 : ¬(T1Space (sp14)) :=
  propLogic4 _ _ fact802 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp14)))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic17 _ _ fact310 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact805 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic1 _ _ fact804 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp14)))
private theorem fact806 : TopologyByExample.PathPreconnectedSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp34)))
private theorem fact807 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp34)) :=
  have _h1779 : Nonempty (sp60) := condition305
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact808 : ¬(TopologyByExample.ArcConnectedSpace (sp14)) :=
  propLogic16 _ _ fact807 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp34)))
private theorem fact809 : ¬(T2Space (sp14)) :=
  propLogic24 _ _ _ fact806 fact808 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp14)))
private theorem fact810 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic17 _ _ fact311 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact811 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic16 _ _ fact312 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact812 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic99 _ _ _ fact313 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact813 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic17 _ _ fact314 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact814 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic17 _ _ fact315 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact815 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic17 _ _ fact316 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact816 : CompactSpace (sp14) :=
  propLogic20 _ _ fact317 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact817 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic17 _ _ fact318 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact818 : ¬(PrespectralSpace (sp14)) :=
  propLogic17 _ _ fact319 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact819 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic20 _ _ fact320 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact820 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic17 _ _ fact321 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact821 : LocallyPathConnectedSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp34)))
private theorem fact822 : LocallyConnectedSpace (sp14) :=
  propLogic0 _ _ fact821 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp14)))
private theorem fact823 : CountablyCompactSpace (sp34) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp60)))
private theorem fact824 : CountablyCompactSpace (sp14) :=
  propLogic20 _ _ fact823 («conditional_rule.closed-extension-countably-compact» (X := (sp34)))
private theorem fact825 : ¬(FirstCountableTopology (sp14)) :=
  propLogic17 _ _ fact325 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact826 : ¬(PerfectlyNormalSpace (sp14)) :=
  propLogic39 _ _ _ fact824 fact825 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp14)))
private theorem fact827 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic39 _ _ _ fact822 fact826 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp14)))
private theorem fact828 : ¬(Finite (sp14)) :=
  propLogic17 _ _ fact323 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact829 : ¬(Countable (sp14)) :=
  propLogic17 _ _ fact324 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact830 : ¬(SecondCountableTopology (sp14)) :=
  propLogic17 _ _ fact326 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact831 : BaireSpace (sp14) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact832 : T0Space (sp14) :=
  propLogic20 _ _ fact328 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact833 : TopologyByExample.TDSpace (sp44) :=
  propLogic30 _ _ fact729 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty (sp66) := by
  have h1833 : Nonempty TopologyByExample.MisraE0 := condition182
  let : Nonempty TopologyByExample.MisraE0 := h1833
  have h1832 : Nonempty (sp66) := inferInstance
  exact h1832
private theorem fact835 : ¬(T1Space (sp44)) :=
  have _h1834 : Nonempty (sp66) := condition834
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1837 : Nonempty (sp66) := condition834
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact837 : ¬(T2Space (sp44)) :=
  have _h1840 : Nonempty (sp66) := condition834
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact838 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ fact733 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ fact734 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact840 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ fact735 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact841 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic28 _ _ fact736 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic28 _ _ fact737 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic28 _ _ fact738 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic28 _ _ fact739 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact845 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic28 _ _ fact740 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact846 : CompactSpace (sp44) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact847 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic28 _ _ fact742 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact848 : ¬(PrespectralSpace (sp44)) :=
  propLogic28 _ _ fact743 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact849 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic30 _ _ fact744 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic28 _ _ fact745 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1869 : Nonempty (sp66) := condition834
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact852 : ¬(Finite (sp44)) :=
  propLogic28 _ _ fact747 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact853 : ¬(Countable (sp44)) :=
  propLogic28 _ _ fact748 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact854 : ¬(FirstCountableTopology (sp44)) :=
  propLogic28 _ _ fact749 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact855 : ¬(SecondCountableTopology (sp44)) :=
  propLogic28 _ _ fact750 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact856 : BaireSpace (sp44) :=
  propLogic30 _ _ fact751 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact857 : T0Space (sp44) :=
  propLogic30 _ _ fact752 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact858 : TopologyByExample.TDSpace (sp64) :=
  propLogic30 _ _ fact14 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MisraE0)))
private theorem fact859 : ¬(T1Space (sp64)) :=
  have _h1886 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MisraE0)))
private theorem fact860 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h1889 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MisraE0)))
private theorem fact861 : ¬(T2Space (sp64)) :=
  have _h1892 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MisraE0)))
private theorem fact862 : TopologyByExample.DSpace (sp64) :=
  propLogic30 _ _ fact85 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MisraE0)))
private theorem fact863 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic30 _ _ fact532 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MisraE0)))
private theorem fact864 : TopologyByExample.SoberSpace (sp64) :=
  propLogic30 _ _ fact28 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MisraE0)))
private theorem fact865 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic28 _ _ fact12 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MisraE0)))
private theorem fact866 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic28 _ _ fact15 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MisraE0)))
private theorem fact867 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic28 _ _ fact24 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MisraE0)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic28 _ _ fact26 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MisraE0)))
private theorem fact869 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic28 _ _ fact32 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact870 : CompactSpace (sp64) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact871 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic28 _ _ fact31 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MisraE0)))
private theorem fact872 : ¬(PrespectralSpace (sp64)) :=
  propLogic28 _ _ fact23 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MisraE0)))
private theorem fact873 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic30 _ _ fact222 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MisraE0)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic28 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MisraE0)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h1921 : Nonempty TopologyByExample.MisraE0 := condition182
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MisraE0)))
private theorem fact876 : ¬(Finite (sp64)) :=
  propLogic28 _ _ fact45 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MisraE0)))
private theorem fact877 : ¬(Countable (sp64)) :=
  propLogic28 _ _ fact48 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact878 : ¬(FirstCountableTopology (sp64)) :=
  propLogic28 _ _ fact51 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact879 : ¬(SecondCountableTopology (sp64)) :=
  propLogic28 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MisraE0)))
private theorem fact880 : BaireSpace (sp64) :=
  propLogic30 _ _ fact476 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MisraE0)))
private theorem fact881 : T0Space (sp64) :=
  propLogic30 _ _ fact19 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MisraE0)))
private theorem fact882 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic28 _ _ fact378 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact883 : ¬(T1Space (sp10)) :=
  have _h1938 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact884 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1941 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact885 : ¬(T2Space (sp10)) :=
  have _h1944 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact886 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic28 _ _ fact382 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact887 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic28 _ _ fact383 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact888 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic28 _ _ fact384 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact889 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic27 _ _ fact385 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic33 _ _ _ fact386 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact891 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic28 _ _ fact387 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact892 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic28 _ _ fact388 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact893 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic28 _ _ fact389 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact894 : ¬(CompactSpace (sp10)) :=
  propLogic28 _ _ fact390 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact895 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic28 _ _ fact391 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact896 : ¬(PrespectralSpace (sp10)) :=
  propLogic28 _ _ fact392 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact897 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic30 _ _ fact393 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact898 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic28 _ _ fact394 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact899 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1973 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact900 : ¬(Finite (sp10)) :=
  propLogic28 _ _ fact396 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact901 : Countable (sp10) :=
  propLogic30 _ _ fact397 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact902 : ¬(FirstCountableTopology (sp10)) :=
  propLogic28 _ _ fact398 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact903 : ¬(SecondCountableTopology (sp10)) :=
  propLogic28 _ _ fact399 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact904 : BaireSpace (sp10) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact905 : T0Space (sp10) :=
  propLogic30 _ _ fact401 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact906 : TopologyByExample.TDSpace (sp56) :=
  propLogic29 _ _ _ Shared02.fact797 Shared01.fact387 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact907 : T1Space (sp56) :=
  propLogic29 _ _ _ Shared02.fact783 Shared01.fact378 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact909 : ¬(T2Space (sp56)) :=
  propLogic26 _ _ _ Shared01.fact391 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact910 : TopologyByExample.DSpace (sp56) :=
  propLogic29 _ _ _ Shared02.fact784 Shared01.fact379 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact911 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic29 _ _ _ Shared00.fact461 Shared01.fact392 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact912 : TopologyByExample.SoberSpace (sp56) :=
  propLogic29 _ _ _ Shared02.fact779 Shared01.fact376 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact913 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic32 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact914 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic32 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact915 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic32 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact916 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact917 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact918 : ¬(CompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact919 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact920 : ¬(PrespectralSpace (sp56)) :=
  propLogic32 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact921 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic29 _ _ _ Shared00.fact445 Shared01.fact365 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact922 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic32 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact923 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic26 _ _ _ Shared01.fact393 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact924 : ¬(Finite (sp56)) :=
  propLogic32 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact925 : Countable (sp56) :=
  propLogic29 _ _ _ Shared02.fact793 Shared01.fact356 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact926 : ¬(FirstCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared01.fact353 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact927 : ¬(SecondCountableTopology (sp56)) :=
  propLogic26 _ _ _ Shared01.fact358 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact928 : BaireSpace (sp56) :=
  propLogic29 _ _ _ Shared02.fact768 Shared01.fact363 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact929 : T0Space (sp56) :=
  propLogic29 _ _ _ Shared02.fact799 Shared01.fact390 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact930 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic17 _ _ fact402 («conditional_rule.closed-extension-t-d» (X := (sp12)))
private theorem fact931 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic17 _ _ fact408 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact932 : ¬(T1Space (sp2)) :=
  propLogic4 _ _ fact931 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact933 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic17 _ _ fact409 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact934 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact935 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-path-connected» (X := (sp12)))
private theorem fact936 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp12)) :=
  have _h2050 : Nonempty (sp25) := condition404
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact937 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic16 _ _ fact936 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp12)))
private theorem fact938 : ¬(T2Space (sp2)) :=
  propLogic24 _ _ _ fact935 fact937 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic17 _ _ fact410 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ fact411 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic99 _ _ _ fact412 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic17 _ _ fact413 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic17 _ _ fact414 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic17 _ _ fact415 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact945 : CompactSpace (sp2) :=
  propLogic20 _ _ fact416 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact946 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic17 _ _ fact417 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact947 : ¬(PrespectralSpace (sp2)) :=
  propLogic17 _ _ fact418 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact948 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic20 _ _ fact419 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic17 _ _ fact420 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact950 : LocallyPathConnectedSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp12)))
private theorem fact951 : LocallyConnectedSpace (sp2) :=
  propLogic0 _ _ fact950 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact952 : CountablyCompactSpace (sp12) :=
  propLogic13 _ («conditional_rule.open-extension-countably-compact» (X := (sp25)))
private theorem fact953 : CountablyCompactSpace (sp2) :=
  propLogic20 _ _ fact952 («conditional_rule.closed-extension-countably-compact» (X := (sp12)))
private theorem fact954 : ¬(FirstCountableTopology (sp2)) :=
  propLogic17 _ _ fact424 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact955 : ¬(PerfectlyNormalSpace (sp2)) :=
  propLogic39 _ _ _ fact953 fact954 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp2)))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic39 _ _ _ fact951 fact955 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp2)))
private theorem fact957 : ¬(Finite (sp2)) :=
  propLogic17 _ _ fact422 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact958 : Countable (sp2) :=
  propLogic20 _ _ fact423 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact959 : ¬(SecondCountableTopology (sp2)) :=
  propLogic17 _ _ fact425 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact960 : BaireSpace (sp2) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact961 : T0Space (sp2) :=
  propLogic20 _ _ fact427 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact962 : TotallySeparatedSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instTotallySeparatedSpace
private theorem fact963 : T2Space TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact962 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MichaelLine)))
private theorem fact964 : T1Space TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MichaelLine)))
private theorem fact965 : TopologyByExample.TDSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MichaelLine)))
private theorem fact966 : TopologyByExample.KCSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MichaelLine)))
private theorem fact967 : TopologyByExample.DSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact968 : TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine :=
  propLogic5 _ _ fact966 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MichaelLine)))
private theorem fact969 : TopologyByExample.SoberSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MichaelLine)))
private theorem fact970 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MichaelLine) := TopologyByExample.MichaelLine.not_weaklyLocallyCompactSpace
private theorem fact971 : ¬(LocallyCompactSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact970 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact972 : ¬(AlexandrovDiscrete TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine) :=
  propLogic12 _ _ _ fact965 fact972 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.MichaelLine)))
private theorem fact974 : ¬(TopologyByExample.CSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact975 : ¬(TopologyByExample.BSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact974 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.MichaelLine)))
private theorem fact976 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine) :=
  propLogic11 _ _ _ fact969 fact971 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact977 : ¬(CompactSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact970 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact978 : ¬(PrespectralSpace TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact971 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact979 : TopologyByExample.CoherentSpace TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MichaelLine)))
private theorem fact980 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact977 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.MichaelLine)))
private theorem fact981 : ZeroDimensionalSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instZeroDimensionalSpace
private theorem fact982 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.MichaelLine) := TopologyByExample.HomeoGroups.michaelLine_not_compactOpenHomeoGroup
private theorem fact983 : ¬(Finite TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact982 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.MichaelLine)))
private theorem fact984 : ¬(∀ s : Set TopologyByExample.MichaelLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MichaelLine.not_countableExtent
private theorem fact985 : ¬(LindelofSpace TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.MichaelLine)))
private theorem fact986 : ¬(Countable TopologyByExample.MichaelLine) :=
  propLogic1 _ _ fact985 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact987 : FirstCountableTopology TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instFirstCountableTopology
private theorem fact988 : ¬(SecondCountableTopology TopologyByExample.MichaelLine) :=
  propLogic4 _ _ fact985 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.MichaelLine)))
private theorem fact989 : BaireSpace TopologyByExample.MichaelLine := TopologyByExample.MichaelLine.instBaireSpace
private theorem fact990 : T0Space TopologyByExample.MichaelLine :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.MichaelLine)))
private theorem fact991 : T1Space (sp53) :=
  propLogic37 _ _ _ Shared02.fact783 Shared03.fact26 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition992 : Nonempty TopologyByExample.MetricFan := by
  have h2147 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h2147
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2148 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2149 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic63 _ _ _ Shared03.fact45 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact994 : ¬(T2Space (sp53)) :=
  have _h2152 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact50 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact995 : ¬(CompactSpace (sp53)) :=
  have _h2156 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2157 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic32 _ _ _ Shared00.fact447 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2160 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2161 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact997 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic69 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact998 : ¬(T1Space (sp4)) :=
  propLogic69 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact999 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1000 : ¬(T2Space (sp4)) :=
  propLogic69 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1001 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic26 _ _ _ Shared02.fact807 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1002 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic70 _ _ _ fact1001 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1003 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic26 _ _ _ Shared02.fact825 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1004 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic70 _ _ _ fact1003 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1005 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic26 _ _ _ Shared02.fact818 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1006 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic70 _ _ _ fact1005 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1007 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic69 _ _ _ Shared02.fact44 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2188 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2188
private theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2189 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2190 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic66 _ _ _ _ _ Shared03.fact47 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1010 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic26 _ _ _ fact1009 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1011 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic70 _ _ _ fact1010 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1012 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2197 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact31 («conditional_rule.product-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1013 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic26 _ _ _ fact1012 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1014 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic70 _ _ _ fact1013 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1015 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2205 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2206 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact30 («conditional_rule.product-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic26 _ _ _ fact1015 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic70 _ _ _ fact1016 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1018 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic37 _ _ _ Shared03.fact298 Shared03.fact39 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact239 fact1018 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic71 _ _ _ Shared03.fact907 fact1019 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1021 : ¬(CompactSpace (sp19)) :=
  propLogic32 _ _ _ Shared03.fact235 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1022 : ¬(CompactSpace (sp4)) :=
  propLogic70 _ _ _ fact1021 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1023 : LocallyCompactSpace (sp45) :=
  propLogic37 _ _ _ Shared03.fact297 Shared03.fact33 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1024 : LocallyCompactSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact238 fact1023 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1025 : LocallyCompactSpace (sp4) :=
  propLogic71 _ _ _ Shared03.fact906 fact1024 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1026 : PrespectralSpace (sp45) :=
  propLogic37 _ _ _ Shared03.fact296 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1027 : PrespectralSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact236 fact1026 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1028 : PrespectralSpace (sp4) :=
  propLogic71 _ _ _ Shared02.fact328 fact1027 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1029 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic26 _ _ _ Shared02.fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic70 _ _ _ fact1029 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic32 _ _ _ Shared03.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic70 _ _ _ fact1031 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic69 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1034 : ¬(Finite (sp4)) :=
  propLogic69 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1035 : ¬(Countable (sp45)) :=
  have _h2247 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact40 («conditional_rule.product-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1036 : ¬(Countable (sp19)) :=
  propLogic26 _ _ _ fact1035 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1037 : ¬(Countable (sp4)) :=
  propLogic70 _ _ _ fact1036 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1038 : FirstCountableTopology (sp19) :=
  propLogic29 _ _ _ Shared03.fact243 Shared02.fact810 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1039 : FirstCountableTopology (sp4) :=
  propLogic71 _ _ _ Shared02.fact330 fact1038 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1040 : SecondCountableTopology (sp19) :=
  propLogic29 _ _ _ Shared03.fact253 Shared02.fact814 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1041 : SecondCountableTopology (sp4) :=
  propLogic71 _ _ _ Shared02.fact329 fact1040 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1042 : BaireSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact229 Shared02.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1043 : BaireSpace (sp4) :=
  propLogic71 _ _ _ Shared02.fact324 fact1042 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1044 : T0Space (sp19) :=
  propLogic29 _ _ _ Shared03.fact256 Shared02.fact821 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1045 : T0Space (sp4) :=
  propLogic71 _ _ _ Shared03.fact927 fact1044 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp19)))
private theorem fact1046 : TopologyByExample.TDSpace (sp19) :=
  propLogic29 _ _ _ Shared03.fact257 Shared02.fact820 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1047 : ¬(T1Space (sp19)) :=
  propLogic32 _ _ _ Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1048 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic32 _ _ _ Shared03.fact247 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1049 : ¬(T2Space (sp19)) :=
  propLogic32 _ _ _ Shared03.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1050 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2278 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2279 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact29 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic26 _ _ _ fact1050 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic32 _ _ _ Shared03.fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1053 : ¬(Finite (sp19)) :=
  propLogic32 _ _ _ Shared03.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp45)))
private theorem fact1054 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic32 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1055 : ¬(T1Space (sp18)) :=
  propLogic32 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1056 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic32 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1057 : ¬(T2Space (sp18)) :=
  propLogic32 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1058 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic26 _ _ _ Shared02.fact807 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1059 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic26 _ _ _ Shared02.fact825 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1060 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic26 _ _ _ Shared02.fact818 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1061 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic32 _ _ _ Shared02.fact44 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1062 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic26 _ _ _ fact1009 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1063 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic26 _ _ _ fact1012 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1064 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic26 _ _ _ fact1015 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1065 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic29 _ _ _ Shared03.fact907 fact1018 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1066 : CompactSpace (sp45) :=
  propLogic37 _ _ _ Shared03.fact295 Shared03.fact38 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1067 : CompactSpace (sp18) :=
  propLogic29 _ _ _ Shared03.fact901 fact1066 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1068 : LocallyCompactSpace (sp18) :=
  propLogic29 _ _ _ Shared03.fact906 fact1023 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1069 : PrespectralSpace (sp18) :=
  propLogic29 _ _ _ Shared02.fact328 fact1026 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1070 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic26 _ _ _ Shared02.fact805 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1071 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h2322 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2323 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact46 («conditional_rule.product-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1072 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic26 _ _ _ fact1071 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1073 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic32 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1074 : ¬(Finite (sp18)) :=
  propLogic32 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1075 : ¬(Countable (sp18)) :=
  propLogic26 _ _ _ fact1035 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1076 : FirstCountableTopology (sp18) :=
  propLogic29 _ _ _ Shared02.fact330 Shared02.fact810 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1077 : SecondCountableTopology (sp18) :=
  propLogic29 _ _ _ Shared02.fact329 Shared02.fact814 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1078 : BaireSpace (sp18) :=
  propLogic29 _ _ _ Shared02.fact324 Shared02.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1079 : T0Space (sp18) :=
  propLogic29 _ _ _ Shared03.fact927 Shared02.fact821 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp45)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2341 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2342 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact27 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : ¬(Finite (sp45)) :=
  have _h2345 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1008
  have _h2346 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition158
  propLogic26 _ _ _ Shared03.fact42 («conditional_rule.product-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact1091 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic26 _ _ _ fact1082 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1084 : ¬(T1Space (sp21)) :=
  propLogic32 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ fact1084 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1086 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ fact1086 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1088 : ¬(T2Space (sp21)) :=
  propLogic32 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ fact1088 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1090 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic26 _ _ _ fact1090 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1093 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic26 _ _ _ fact1092 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1094 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic26 _ _ _ fact1094 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic32 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1100 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1101 : ¬(CompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1102 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1103 : ¬(PrespectralSpace (sp6)) :=
  propLogic32 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1104 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact1068 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic26 _ _ _ fact1104 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1106 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic32 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1107 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic32 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic26 _ _ _ fact1107 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1109 : ¬(Finite (sp6)) :=
  propLogic32 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1110 : Countable (sp21) :=
  propLogic29 _ _ _ Shared03.fact299 Shared02.fact1076 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1111 : Countable (sp6) :=
  propLogic29 _ _ _ Shared02.fact793 fact1110 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1112 : FirstCountableTopology (sp21) :=
  propLogic29 _ _ _ Shared03.fact302 Shared02.fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1113 : FirstCountableTopology (sp6) :=
  propLogic29 _ _ _ Shared02.fact788 fact1112 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1114 : SecondCountableTopology (sp21) :=
  propLogic29 _ _ _ Shared03.fact305 Shared02.fact1088 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1115 : SecondCountableTopology (sp6) :=
  propLogic29 _ _ _ Shared02.fact794 fact1114 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1116 : BaireSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact291 Shared00.fact920 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1117 : BaireSpace (sp6) :=
  propLogic29 _ _ _ Shared02.fact768 fact1116 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1118 : T0Space (sp21) :=
  propLogic29 _ _ _ Shared03.fact306 Shared02.fact1093 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1119 : T0Space (sp6) :=
  propLogic29 _ _ _ Shared02.fact799 fact1118 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp21)))
private theorem fact1120 : TopologyByExample.TDSpace (sp15) :=
  propLogic71 _ _ _ Shared02.fact797 Shared01.fact593 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1121 : ¬(T1Space (sp15)) :=
  propLogic70 _ _ _ Shared01.fact596 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact582 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1123 : ¬(T2Space (sp15)) :=
  propLogic70 _ _ _ Shared01.fact598 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1124 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact576 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact599 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic69 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic69 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic69 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic69 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1131 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic69 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1132 : ¬(CompactSpace (sp15)) :=
  propLogic69 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1133 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic69 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1134 : ¬(PrespectralSpace (sp15)) :=
  propLogic69 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1135 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact559 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic69 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic70 _ _ _ Shared01.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1138 : ¬(Finite (sp15)) :=
  propLogic69 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1139 : Countable (sp15) :=
  propLogic71 _ _ _ Shared02.fact793 Shared01.fact574 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1140 : FirstCountableTopology (sp15) :=
  propLogic71 _ _ _ Shared02.fact788 Shared01.fact579 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1141 : SecondCountableTopology (sp15) :=
  propLogic71 _ _ _ Shared02.fact794 Shared01.fact587 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1142 : BaireSpace (sp15) :=
  propLogic71 _ _ _ Shared02.fact768 Shared01.fact555 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1143 : T0Space (sp15) :=
  propLogic71 _ _ _ Shared02.fact799 Shared01.fact594 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1144 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact1091 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : ¬(T1Space (sp26)) :=
  propLogic26 _ _ _ Shared00.fact939 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic26 _ _ _ Shared00.fact932 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : ¬(T2Space (sp26)) :=
  propLogic26 _ _ _ Shared00.fact941 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1148 : TopologyByExample.DSpace (sp26) :=
  propLogic29 _ _ _ Shared02.fact784 Shared02.fact1085 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1149 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic29 _ _ _ Shared00.fact461 Shared00.fact942 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1150 : TopologyByExample.SoberSpace (sp26) :=
  propLogic29 _ _ _ Shared02.fact779 Shared00.fact937 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1151 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic32 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1152 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic32 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1153 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic32 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1154 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1155 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1156 : ¬(CompactSpace (sp26)) :=
  propLogic32 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1157 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1158 : ¬(PrespectralSpace (sp26)) :=
  propLogic32 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1159 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic26 _ _ _ Shared02.fact1068 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic32 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1161 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic26 _ _ _ Shared00.fact945 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1162 : ¬(Finite (sp26)) :=
  propLogic32 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1163 : Countable (sp26) :=
  propLogic29 _ _ _ Shared02.fact793 Shared02.fact1076 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1164 : FirstCountableTopology (sp26) :=
  propLogic29 _ _ _ Shared02.fact788 Shared02.fact1079 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1165 : SecondCountableTopology (sp26) :=
  propLogic29 _ _ _ Shared02.fact794 Shared02.fact1088 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1166 : BaireSpace (sp26) :=
  propLogic29 _ _ _ Shared02.fact768 Shared00.fact920 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1167 : T0Space (sp26) :=
  propLogic29 _ _ _ Shared02.fact799 Shared02.fact1093 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1168 : TopologyByExample.TDSpace (sp48) :=
  propLogic19 _ _ _ Shared02.fact797 Shared02.fact348 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1169 : ¬(T1Space (sp48)) :=
  have _h2523 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2524 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact349 («conditional_rule.product-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1170 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2527 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic53 _ _ _ Shared02.fact344 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1171 : ¬(T2Space (sp48)) :=
  have _h2531 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2532 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact350 («conditional_rule.product-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1172 : TopologyByExample.DSpace (sp48) :=
  propLogic19 _ _ _ Shared02.fact784 Shared03.fact974 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1173 : TopologyByExample.SoberSpace (sp48) :=
  propLogic19 _ _ _ Shared02.fact779 Shared03.fact975 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1174 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic5 _ _ fact1173 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1175 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2541 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2542 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact436 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1176 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2545 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic38 _ _ _ _ _ Shared00.fact458 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1177 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2549 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2550 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact439 («conditional_rule.product-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1178 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2553 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2554 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact438 («conditional_rule.product-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1179 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  have _h2557 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact780 («conditional_rule.product-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1180 : ¬(CompactSpace (sp48)) :=
  have _h2561 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2562 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact447 («conditional_rule.product-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1181 : ¬(LocallyCompactSpace (sp48)) :=
  have _h2565 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2566 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic47 _ _ _ Shared02.fact774 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1182 : ¬(PrespectralSpace (sp48)) :=
  have _h2569 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2570 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared02.fact775 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1183 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2573 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic46 _ _ _ _ _ Shared03.fact981 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2577 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact456 («conditional_rule.product-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1185 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2581 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic35 _ _ _ Shared02.fact353 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1186 : ¬(Finite (sp48)) :=
  have _h2585 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic25 _ _ _ Shared00.fact454 («conditional_rule.product-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1187 : Countable (sp48) :=
  propLogic19 _ _ _ Shared02.fact793 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1188 : FirstCountableTopology (sp48) :=
  propLogic19 _ _ _ Shared02.fact788 Shared03.fact997 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1189 : SecondCountableTopology (sp48) :=
  propLogic19 _ _ _ Shared02.fact794 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1190 : BaireSpace (sp48) :=
  have _h2595 : Nonempty TopologyByExample.MetricFan := condition992
  have _h2596 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition132
  propLogic49 _ _ _ _ _ _ _ Shared02.fact768 Shared03.fact971 Shared03.fact976 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1191 : T0Space (sp48) :=
  propLogic19 _ _ _ Shared02.fact799 Shared03.fact1013 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1192 : TopologyByExample.TDSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact797 Shared03.fact839 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1193 : T1Space (sp58) :=
  propLogic72 _ _ _ Shared02.fact783 Shared03.fact827 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic35 _ _ _ Shared01.fact1239 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1195 : ¬(T2Space (sp58)) :=
  propLogic35 _ _ _ Shared01.fact1241 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1196 : TopologyByExample.DSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact784 Shared03.fact828 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1197 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic72 _ _ _ Shared00.fact461 Shared01.fact1243 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1198 : TopologyByExample.SoberSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact779 Shared01.fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic25 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1200 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic25 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1201 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic25 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1202 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic25 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1203 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1204 : ¬(CompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1205 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1206 : ¬(PrespectralSpace (sp58)) :=
  propLogic25 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1207 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  propLogic35 _ _ _ Shared03.fact814 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic25 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic35 _ _ _ Shared01.fact1244 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1210 : ¬(Finite (sp58)) :=
  propLogic25 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1211 : Countable (sp58) :=
  propLogic72 _ _ _ Shared02.fact793 Shared03.fact825 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1212 : FirstCountableTopology (sp58) :=
  propLogic72 _ _ _ Shared02.fact788 Shared01.fact917 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1213 : SecondCountableTopology (sp58) :=
  propLogic72 _ _ _ Shared02.fact794 Shared03.fact823 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1214 : BaireSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact768 Shared01.fact902 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1215 : T0Space (sp58) :=
  propLogic72 _ _ _ Shared02.fact799 Shared03.fact841 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic28 _ _ fact1083 («conditional_rule.open-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1217 : Nonempty (sp6) := by
  have h2652 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h2652
  have h2651 : Nonempty (sp6) := inferInstance
  exact h2651
private theorem fact1218 : ¬(T1Space (sp0)) :=
  have _h2653 : Nonempty (sp6) := condition1217
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp6)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2656 : Nonempty (sp6) := condition1217
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp6)))
private theorem fact1220 : ¬(T2Space (sp0)) :=
  have _h2659 : Nonempty (sp6) := condition1217
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp6)))
private theorem fact1221 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic28 _ _ fact1091 («conditional_rule.open-extension-d-space» (X := (sp6)))
private theorem fact1222 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic28 _ _ fact1093 («conditional_rule.open-extension-well-filtered» (X := (sp6)))
private theorem fact1223 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic28 _ _ fact1095 («conditional_rule.open-extension-sober» (X := (sp6)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic28 _ _ fact1096 («conditional_rule.open-extension-alexandrov» (X := (sp6)))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic28 _ _ fact1097 («conditional_rule.open-extension-scott» (X := (sp6)))
private theorem fact1226 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic28 _ _ fact1098 («conditional_rule.open-extension-b-space» (X := (sp6)))
private theorem fact1227 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic28 _ _ fact1099 («conditional_rule.open-extension-c-space» (X := (sp6)))
private theorem fact1228 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic28 _ _ fact1100 («conditional_rule.open-extension-core-compact» (X := (sp6)))
private theorem fact1229 : CompactSpace (sp0) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp6)))
private theorem fact1230 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic28 _ _ fact1102 («conditional_rule.open-extension-locally-compact» (X := (sp6)))
private theorem fact1231 : ¬(PrespectralSpace (sp0)) :=
  propLogic28 _ _ fact1103 («conditional_rule.open-extension-compact-open-basis» (X := (sp6)))
private theorem fact1232 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic28 _ _ fact1105 («conditional_rule.open-extension-coherent» (X := (sp6)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic28 _ _ fact1106 («conditional_rule.open-extension-noetherian» (X := (sp6)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2688 : Nonempty (sp6) := condition1217
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1235 : ¬(Finite (sp0)) :=
  propLogic28 _ _ fact1109 («conditional_rule.open-extension-finite» (X := (sp6)))
private theorem fact1236 : Countable (sp0) :=
  propLogic30 _ _ fact1111 («conditional_rule.open-extension-countable» (X := (sp6)))
private theorem fact1237 : FirstCountableTopology (sp0) :=
  propLogic30 _ _ fact1113 («conditional_rule.open-extension-first-countable» (X := (sp6)))
private theorem fact1238 : SecondCountableTopology (sp0) :=
  propLogic30 _ _ fact1115 («conditional_rule.open-extension-second-countable» (X := (sp6)))
private theorem fact1239 : BaireSpace (sp0) :=
  propLogic30 _ _ fact1117 («conditional_rule.open-extension-baire» (X := (sp6)))
private theorem fact1240 : T0Space (sp0) :=
  propLogic30 _ _ fact1119 («conditional_rule.open-extension-t0» (X := (sp6)))
private theorem fact1241 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1168 («conditional_rule.open-extension-t-d» (X := (sp48)))
private theorem fact1242 : TopologyByExample.TDSpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact309 fact1241 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1243 : ¬(T1Space (sp5)) :=
  propLogic25 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic25 _ _ _ Shared03.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1245 : ¬(T2Space (sp5)) :=
  propLogic25 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1246 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic25 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1247 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic25 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1248 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic25 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1249 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1175 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic35 _ _ _ fact1249 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1176 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic35 _ _ _ fact1251 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1253 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1177 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact1254 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic35 _ _ _ fact1253 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1255 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1178 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic35 _ _ _ fact1255 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1179 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact1258 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic35 _ _ _ fact1257 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1259 : CompactSpace (TopologyByExample.OpenExtension (sp48)) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact1260 : CompactSpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact295 fact1259 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1261 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1181 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact1262 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic35 _ _ _ fact1261 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1263 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1182 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact1264 : ¬(PrespectralSpace (sp5)) :=
  propLogic35 _ _ _ fact1263 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1265 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1183 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact1266 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic35 _ _ _ fact1265 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (sp48))) :=
  propLogic28 _ _ fact1184 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact1268 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic35 _ _ _ fact1267 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1269 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic25 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1270 : ¬(Finite (sp5)) :=
  propLogic25 _ _ _ Shared03.fact301 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1271 : Countable (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1187 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact1272 : Countable (sp5) :=
  propLogic72 _ _ _ Shared03.fact299 fact1271 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1273 : FirstCountableTopology (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1188 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact1274 : FirstCountableTopology (sp5) :=
  propLogic72 _ _ _ Shared03.fact302 fact1273 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1275 : SecondCountableTopology (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1189 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact1276 : SecondCountableTopology (sp5) :=
  propLogic72 _ _ _ Shared03.fact305 fact1275 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1277 : BaireSpace (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1190 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact1278 : BaireSpace (sp5) :=
  propLogic72 _ _ _ Shared03.fact291 fact1277 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1279 : T0Space (TopologyByExample.OpenExtension (sp48)) :=
  propLogic30 _ _ fact1191 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact1280 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared03.fact306 fact1279 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.OpenExtension (sp48))))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic28 _ _ fact1144 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty (sp26) := by
  have h2786 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h2786
  have h2785 : Nonempty (sp26) := inferInstance
  exact h2785
private theorem fact1283 : ¬(T1Space (sp13)) :=
  have _h2787 : Nonempty (sp26) := condition1282
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2790 : Nonempty (sp26) := condition1282
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1285 : ¬(T2Space (sp13)) :=
  have _h2793 : Nonempty (sp26) := condition1282
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1286 : TopologyByExample.DSpace (sp13) :=
  propLogic30 _ _ fact1148 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1287 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic30 _ _ fact1149 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1288 : TopologyByExample.SoberSpace (sp13) :=
  propLogic30 _ _ fact1150 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic28 _ _ fact1151 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic28 _ _ fact1152 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic28 _ _ fact1153 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic28 _ _ fact1154 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic28 _ _ fact1155 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1294 : CompactSpace (sp13) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic28 _ _ fact1157 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1296 : ¬(PrespectralSpace (sp13)) :=
  propLogic28 _ _ fact1158 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1297 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic28 _ _ fact1159 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic28 _ _ fact1160 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2822 : Nonempty (sp26) := condition1282
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1300 : ¬(Finite (sp13)) :=
  propLogic28 _ _ fact1162 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1301 : Countable (sp13) :=
  propLogic30 _ _ fact1163 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1302 : FirstCountableTopology (sp13) :=
  propLogic30 _ _ fact1164 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1303 : SecondCountableTopology (sp13) :=
  propLogic30 _ _ fact1165 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1304 : BaireSpace (sp13) :=
  propLogic30 _ _ fact1166 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1305 : T0Space (sp13) :=
  propLogic30 _ _ fact1167 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1306 : TopologyByExample.TDSpace (sp30) :=
  propLogic30 _ _ fact1192 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1307 : Nonempty (sp58) := by
  have h2840 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h2840
  have h2839 : Nonempty (sp58) := inferInstance
  exact h2839
private theorem fact1308 : ¬(T1Space (sp30)) :=
  have _h2841 : Nonempty (sp58) := condition1307
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1309 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2844 : Nonempty (sp58) := condition1307
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1310 : ¬(T2Space (sp30)) :=
  have _h2847 : Nonempty (sp58) := condition1307
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1311 : TopologyByExample.DSpace (sp30) :=
  propLogic30 _ _ fact1196 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1312 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic30 _ _ fact1197 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1313 : TopologyByExample.SoberSpace (sp30) :=
  propLogic30 _ _ fact1198 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1314 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic28 _ _ fact1199 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1315 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic28 _ _ fact1200 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1316 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic28 _ _ fact1201 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1317 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic28 _ _ fact1202 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1318 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic28 _ _ fact1203 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1319 : CompactSpace (sp30) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1320 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic28 _ _ fact1205 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1321 : ¬(PrespectralSpace (sp30)) :=
  propLogic28 _ _ fact1206 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1322 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic28 _ _ fact1207 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1323 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic28 _ _ fact1208 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1324 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2876 : Nonempty (sp58) := condition1307
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1325 : ¬(Finite (sp30)) :=
  propLogic28 _ _ fact1210 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1326 : Countable (sp30) :=
  propLogic30 _ _ fact1211 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1327 : FirstCountableTopology (sp30) :=
  propLogic30 _ _ fact1212 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1328 : SecondCountableTopology (sp30) :=
  propLogic30 _ _ fact1213 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1329 : BaireSpace (sp30) :=
  propLogic30 _ _ fact1214 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1330 : T0Space (sp30) :=
  propLogic30 _ _ fact1215 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1331 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic32 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1332 : ¬(T1Space (sp3)) :=
  propLogic32 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1334 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1335 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact995 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1336 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact1018 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1337 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact1012 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1338 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic32 _ _ _ Shared02.fact44 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1339 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic29 _ _ _ Shared02.fact332 Shared03.fact1008 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1340 : TopologyByExample.BSpace (sp17) :=
  propLogic71 _ _ _ Shared03.fact290 Shared02.fact725 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1341 : TopologyByExample.BSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact904 fact1340 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1342 : TopologyByExample.CSpace (sp17) :=
  propLogic71 _ _ _ Shared03.fact292 Shared03.fact1005 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1343 : TopologyByExample.CSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact905 fact1342 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1344 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact907 Shared03.fact991 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1345 : ¬(CompactSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact985 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1346 : LocallyCompactSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact906 Shared03.fact1002 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1347 : PrespectralSpace (sp3) :=
  propLogic29 _ _ _ Shared02.fact328 Shared03.fact988 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1348 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact983 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic26 _ _ _ Shared03.fact1004 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1351 : ¬(Finite (sp3)) :=
  propLogic32 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1352 : Countable (sp3) :=
  propLogic29 _ _ _ Shared03.fact910 Shared03.fact994 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1353 : FirstCountableTopology (sp3) :=
  propLogic29 _ _ _ Shared02.fact330 Shared03.fact999 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1354 : SecondCountableTopology (sp3) :=
  propLogic29 _ _ _ Shared02.fact329 Shared03.fact1011 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1355 : BaireSpace (sp3) :=
  propLogic29 _ _ _ Shared02.fact324 Shared03.fact980 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1356 : T0Space (sp3) :=
  propLogic29 _ _ _ Shared03.fact927 Shared03.fact1015 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp17)))
private theorem fact1357 : TopologyByExample.TDSpace (sp17) :=
  propLogic71 _ _ _ Shared03.fact309 Shared02.fact750 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1358 : AlexandrovDiscrete (sp17) :=
  propLogic71 _ _ _ Shared03.fact289 Shared02.fact723 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1359 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic26 _ _ _ Shared02.fact1059 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1360 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact304 Shared02.fact1086 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1361 : TopologyByExample.BSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact290 Shared02.fact1062 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1362 : TopologyByExample.CSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact292 Shared02.fact1066 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1363 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact298 Shared02.fact1074 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1364 : CompactSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact295 Shared02.fact1070 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1365 : LocallyCompactSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact297 Shared02.fact1082 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1366 : PrespectralSpace (sp21) :=
  propLogic29 _ _ _ Shared03.fact296 Shared02.fact1072 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1367 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic26 _ _ _ Shared02.fact1146 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : ¬(Finite (sp21)) :=
  propLogic32 _ _ _ Shared03.fact301 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1369 : TopologyByExample.TDSpace (sp52) :=
  propLogic29 _ _ _ Shared02.fact517 Shared03.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(T1Space (sp52)) :=
  propLogic26 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1371 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1372 : ¬(T2Space (sp52)) :=
  propLogic26 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1373 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1374 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1375 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1376 : AlexandrovDiscrete (sp52) :=
  propLogic29 _ _ _ Shared03.fact445 Shared03.fact289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1377 : TopologyByExample.ScottTopologySpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact1023 Shared03.fact304 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1378 : TopologyByExample.BSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact456 Shared03.fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1379 : TopologyByExample.CSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact457 Shared03.fact292 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1380 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact725 Shared03.fact298 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1381 : CompactSpace (sp52) :=
  propLogic29 _ _ _ Shared02.fact504 Shared03.fact295 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1382 : LocallyCompactSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact724 Shared03.fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1383 : PrespectralSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact721 Shared03.fact296 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1384 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic32 _ _ _ Shared03.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1385 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic32 _ _ _ Shared02.fact513 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1386 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic26 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1387 : ¬(Finite (sp52)) :=
  propLogic26 _ _ _ Shared03.fact301 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1388 : Countable (sp52) :=
  propLogic29 _ _ _ Shared03.fact738 Shared03.fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1389 : FirstCountableTopology (sp52) :=
  propLogic29 _ _ _ Shared03.fact446 Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1390 : SecondCountableTopology (sp52) :=
  propLogic29 _ _ _ Shared03.fact1033 Shared03.fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1391 : BaireSpace (sp52) :=
  propLogic29 _ _ _ Shared03.fact711 Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1392 : T0Space (sp52) :=
  propLogic29 _ _ _ Shared03.fact487 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1393 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic25 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic26 _ _ _ fact1393 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1395 : ¬(T1Space (sp49)) :=
  propLogic25 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1396 : ¬(T1Space (sp22)) :=
  propLogic26 _ _ _ fact1395 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1397 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic25 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1398 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic26 _ _ _ fact1397 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1399 : ¬(T2Space (sp49)) :=
  propLogic25 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1400 : ¬(T2Space (sp22)) :=
  propLogic26 _ _ _ fact1399 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1401 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic35 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic26 _ _ _ fact1401 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1403 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic35 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1404 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic26 _ _ _ fact1403 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1405 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic35 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1406 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic26 _ _ _ fact1405 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1407 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic32 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1408 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1409 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1410 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1411 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1412 : ¬(CompactSpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1413 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1414 : ¬(PrespectralSpace (sp22)) :=
  propLogic32 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1415 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact326 Shared03.fact294 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic29 _ _ _ Shared00.fact445 fact1415 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic32 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic25 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic26 _ _ _ fact1418 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1420 : ¬(Finite (sp22)) :=
  propLogic32 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1421 : Countable (sp49) :=
  propLogic72 _ _ _ Shared03.fact910 Shared03.fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1422 : Countable (sp22) :=
  propLogic29 _ _ _ Shared02.fact793 fact1421 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1423 : FirstCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared02.fact330 Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1424 : FirstCountableTopology (sp22) :=
  propLogic29 _ _ _ Shared02.fact788 fact1423 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1425 : SecondCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared02.fact329 Shared03.fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1426 : SecondCountableTopology (sp22) :=
  propLogic29 _ _ _ Shared02.fact794 fact1425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1427 : BaireSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact324 Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1428 : BaireSpace (sp22) :=
  propLogic29 _ _ _ Shared02.fact768 fact1427 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1429 : T0Space (sp49) :=
  propLogic72 _ _ _ Shared03.fact927 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1430 : T0Space (sp22) :=
  propLogic29 _ _ _ Shared02.fact799 fact1429 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (sp49)))
private theorem fact1431 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact797 Shared03.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1432 : ¬(T1Space (sp54)) :=
  propLogic35 _ _ _ Shared03.fact310 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1433 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact303 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1434 : ¬(T2Space (sp54)) :=
  propLogic35 _ _ _ Shared03.fact311 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1435 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1436 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1437 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1438 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic25 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1439 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic25 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1440 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic25 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1441 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic25 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1442 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic25 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1443 : ¬(CompactSpace (sp54)) :=
  propLogic25 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1444 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic25 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1445 : ¬(PrespectralSpace (sp54)) :=
  propLogic25 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1446 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared00.fact445 Shared03.fact294 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1447 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic25 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1448 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic35 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1449 : ¬(Finite (sp54)) :=
  propLogic25 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1450 : Countable (sp54) :=
  propLogic72 _ _ _ Shared02.fact793 Shared03.fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1451 : FirstCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared02.fact788 Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1452 : SecondCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared02.fact794 Shared03.fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1453 : BaireSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact768 Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1454 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared02.fact799 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1455 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic35 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : ¬(T1Space (sp57)) :=
  propLogic35 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic35 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : ¬(T2Space (sp57)) :=
  propLogic35 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact784 Shared02.fact321 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared00.fact461 Shared02.fact323 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact779 Shared02.fact322 («conditional_rule.sum-sober» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic25 _ _ _ Shared00.fact436 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic25 _ _ _ Shared00.fact458 («conditional_rule.sum-scott» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic25 _ _ _ Shared00.fact439 («conditional_rule.sum-b-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic25 _ _ _ Shared00.fact438 («conditional_rule.sum-c-space» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : ¬(CompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared00.fact447 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : ¬(PrespectralSpace (sp57)) :=
  propLogic25 _ _ _ Shared02.fact775 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared00.fact445 Shared02.fact326 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic25 _ _ _ Shared00.fact456 («conditional_rule.sum-noetherian» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic35 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : ¬(Finite (sp57)) :=
  propLogic25 _ _ _ Shared00.fact454 («conditional_rule.sum-finite» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1474 : Countable (sp57) :=
  propLogic72 _ _ _ Shared02.fact793 Shared03.fact910 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1475 : FirstCountableTopology (sp57) :=
  propLogic72 _ _ _ Shared02.fact788 Shared02.fact330 («conditional_rule.sum-first-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1476 : SecondCountableTopology (sp57) :=
  propLogic72 _ _ _ Shared02.fact794 Shared02.fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1477 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared02.fact768 Shared02.fact324 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared02.fact799 Shared03.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1479 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic28 _ _ fact1394 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1480 : Nonempty (sp22) := by
  have h3190 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h3190
  have h3189 : Nonempty (sp22) := inferInstance
  exact h3189
private theorem fact1481 : ¬(T1Space (sp9)) :=
  have _h3191 : Nonempty (sp22) := condition1480
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact1482 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3194 : Nonempty (sp22) := condition1480
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact1483 : ¬(T2Space (sp9)) :=
  have _h3197 : Nonempty (sp22) := condition1480
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact1484 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic28 _ _ fact1402 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic28 _ _ fact1404 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact1486 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic28 _ _ fact1406 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact1487 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic28 _ _ fact1407 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact1488 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic28 _ _ fact1408 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact1489 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic28 _ _ fact1409 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact1490 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic28 _ _ fact1410 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact1491 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic28 _ _ fact1411 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact1492 : CompactSpace (sp9) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact1493 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic28 _ _ fact1413 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact1494 : ¬(PrespectralSpace (sp9)) :=
  propLogic28 _ _ fact1414 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact1495 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic30 _ _ fact1416 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact1496 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic28 _ _ fact1417 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact1497 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3226 : Nonempty (sp22) := condition1480
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact1498 : ¬(Finite (sp9)) :=
  propLogic28 _ _ fact1420 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact1499 : Countable (sp9) :=
  propLogic30 _ _ fact1422 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact1500 : FirstCountableTopology (sp9) :=
  propLogic30 _ _ fact1424 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact1501 : SecondCountableTopology (sp9) :=
  propLogic30 _ _ fact1426 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact1502 : BaireSpace (sp9) :=
  propLogic30 _ _ fact1428 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact1503 : T0Space (sp9) :=
  propLogic30 _ _ fact1430 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact1504 : TopologyByExample.TDSpace (sp27) :=
  propLogic30 _ _ fact1431 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1505 : Nonempty (sp54) := by
  have h3244 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h3244
  have h3243 : Nonempty (sp54) := inferInstance
  exact h3243
private theorem fact1506 : ¬(T1Space (sp27)) :=
  have _h3245 : Nonempty (sp54) := condition1505
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1507 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3248 : Nonempty (sp54) := condition1505
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1508 : ¬(T2Space (sp27)) :=
  have _h3251 : Nonempty (sp54) := condition1505
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1509 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic28 _ _ fact1435 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1510 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic28 _ _ fact1436 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic28 _ _ fact1437 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ fact1438 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1513 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic28 _ _ fact1439 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ fact1440 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ fact1441 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1516 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic28 _ _ fact1442 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1517 : CompactSpace (sp27) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1518 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic28 _ _ fact1444 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1519 : ¬(PrespectralSpace (sp27)) :=
  propLogic28 _ _ fact1445 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1520 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic30 _ _ fact1446 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1521 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic28 _ _ fact1447 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3280 : Nonempty (sp54) := condition1505
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1523 : ¬(Finite (sp27)) :=
  propLogic28 _ _ fact1449 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1524 : Countable (sp27) :=
  propLogic30 _ _ fact1450 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1525 : FirstCountableTopology (sp27) :=
  propLogic30 _ _ fact1451 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1526 : SecondCountableTopology (sp27) :=
  propLogic30 _ _ fact1452 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1527 : BaireSpace (sp27) :=
  propLogic30 _ _ fact1453 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1528 : T0Space (sp27) :=
  propLogic30 _ _ fact1454 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1529 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic28 _ _ fact1455 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1530 : Nonempty (sp57) := by
  have h3298 : Nonempty TopologyByExample.MetricFan := condition992
  let : Nonempty TopologyByExample.MetricFan := h3298
  have h3297 : Nonempty (sp57) := inferInstance
  exact h3297
private theorem fact1531 : ¬(T1Space (sp29)) :=
  have _h3299 : Nonempty (sp57) := condition1530
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1532 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3302 : Nonempty (sp57) := condition1530
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1533 : ¬(T2Space (sp29)) :=
  have _h3305 : Nonempty (sp57) := condition1530
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1534 : TopologyByExample.DSpace (sp29) :=
  propLogic30 _ _ fact1459 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1535 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic30 _ _ fact1460 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1536 : TopologyByExample.SoberSpace (sp29) :=
  propLogic30 _ _ fact1461 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1537 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic28 _ _ fact1462 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1538 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic28 _ _ fact1463 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1539 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic28 _ _ fact1464 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1540 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic28 _ _ fact1465 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1541 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic28 _ _ fact1466 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1542 : CompactSpace (sp29) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1543 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic28 _ _ fact1468 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1544 : ¬(PrespectralSpace (sp29)) :=
  propLogic28 _ _ fact1469 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1545 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic30 _ _ fact1470 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1546 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ fact1471 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1547 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3334 : Nonempty (sp57) := condition1530
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1548 : ¬(Finite (sp29)) :=
  propLogic28 _ _ fact1473 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1549 : Countable (sp29) :=
  propLogic30 _ _ fact1474 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1550 : FirstCountableTopology (sp29) :=
  propLogic30 _ _ fact1475 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1551 : SecondCountableTopology (sp29) :=
  propLogic30 _ _ fact1476 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1552 : BaireSpace (sp29) :=
  propLogic30 _ _ fact1477 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1553 : T0Space (sp29) :=
  propLogic30 _ _ fact1478 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1554 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic69 _ _ _ Shared03.fact924 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1555 : ¬(T1Space (sp20)) :=
  propLogic69 _ _ _ Shared02.fact333 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1556 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic69 _ _ _ Shared02.fact331 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1557 : ¬(T2Space (sp20)) :=
  propLogic69 _ _ _ Shared02.fact334 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1558 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact300 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1559 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic70 _ _ _ fact1558 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1560 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact307 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic70 _ _ _ fact1560 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1562 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic35 _ _ _ Shared03.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1563 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic70 _ _ _ fact1562 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1564 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic69 _ _ _ Shared02.fact44 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1565 : TopologyByExample.ScottTopologySpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact252 Shared03.fact304 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1566 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic71 _ _ _ Shared02.fact332 fact1565 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1567 : TopologyByExample.BSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact227 Shared03.fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1568 : TopologyByExample.BSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact904 fact1567 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1569 : TopologyByExample.CSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact231 Shared03.fact292 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1570 : TopologyByExample.CSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact905 fact1569 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact239 Shared03.fact298 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1572 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact907 fact1571 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1573 : ¬(CompactSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact235 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1574 : ¬(CompactSpace (sp20)) :=
  propLogic70 _ _ _ fact1573 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1575 : LocallyCompactSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact238 Shared03.fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1576 : LocallyCompactSpace (sp20) :=
  propLogic71 _ _ _ Shared03.fact906 fact1575 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1577 : PrespectralSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact236 Shared03.fact296 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1578 : PrespectralSpace (sp20) :=
  propLogic71 _ _ _ Shared02.fact328 fact1577 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1579 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact232 Shared03.fact294 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1580 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic71 _ _ _ Shared02.fact326 fact1579 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1581 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1582 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic70 _ _ _ fact1581 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1583 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic69 _ _ _ Shared02.fact336 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1584 : ¬(Finite (sp20)) :=
  propLogic69 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1585 : Countable (sp51) :=
  propLogic72 _ _ _ Shared03.fact240 Shared03.fact299 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1586 : Countable (sp20) :=
  propLogic71 _ _ _ Shared03.fact910 fact1585 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1587 : FirstCountableTopology (sp51) :=
  propLogic72 _ _ _ Shared03.fact243 Shared03.fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1588 : FirstCountableTopology (sp20) :=
  propLogic71 _ _ _ Shared02.fact330 fact1587 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1589 : SecondCountableTopology (sp51) :=
  propLogic72 _ _ _ Shared03.fact253 Shared03.fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1590 : SecondCountableTopology (sp20) :=
  propLogic71 _ _ _ Shared02.fact329 fact1589 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1591 : BaireSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact229 Shared03.fact291 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1592 : BaireSpace (sp20) :=
  propLogic71 _ _ _ Shared02.fact324 fact1591 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1593 : T0Space (sp51) :=
  propLogic72 _ _ _ Shared03.fact256 Shared03.fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1594 : T0Space (sp20) :=
  propLogic71 _ _ _ Shared03.fact927 fact1593 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1595 : TopologyByExample.TDSpace (sp51) :=
  propLogic72 _ _ _ Shared03.fact257 Shared03.fact309 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1596 : ¬(T1Space (sp51)) :=
  propLogic25 _ _ _ Shared03.fact259 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact247 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1598 : ¬(T2Space (sp51)) :=
  propLogic25 _ _ _ Shared03.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1599 : AlexandrovDiscrete (sp51) :=
  propLogic72 _ _ _ Shared03.fact226 Shared03.fact289 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic25 _ _ _ Shared03.fact246 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1601 : ¬(Finite (sp51)) :=
  propLogic25 _ _ _ Shared03.fact242 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1602 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic28 _ _ fact1554 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1603 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3448 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1604 : Nonempty (sp20) := by
  have h3449 : Nonempty TopologyByExample.NatTopScottSpace := condition1603
  let : Nonempty TopologyByExample.NatTopScottSpace := h3449
  have h3447 : Nonempty (sp20) := inferInstance
  exact h3447
private theorem fact1605 : ¬(T1Space (sp7)) :=
  have _h3450 : Nonempty (sp20) := condition1604
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact1606 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h3453 : Nonempty (sp20) := condition1604
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact1607 : ¬(T2Space (sp7)) :=
  have _h3456 : Nonempty (sp20) := condition1604
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact1608 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic28 _ _ fact1559 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact1609 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic28 _ _ fact1561 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact1610 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic28 _ _ fact1563 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact1611 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic28 _ _ fact1564 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact1612 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic30 _ _ fact1566 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact1613 : TopologyByExample.BSpace (sp7) :=
  propLogic30 _ _ fact1568 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact1614 : TopologyByExample.CSpace (sp7) :=
  propLogic30 _ _ fact1570 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact1615 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic30 _ _ fact1572 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact1616 : CompactSpace (sp7) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact1617 : LocallyCompactSpace (sp7) :=
  propLogic30 _ _ fact1576 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact1618 : PrespectralSpace (sp7) :=
  propLogic30 _ _ fact1578 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact1619 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic30 _ _ fact1580 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact1620 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic28 _ _ fact1582 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact1621 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h3485 : Nonempty (sp20) := condition1604
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1622 : ¬(Finite (sp7)) :=
  propLogic28 _ _ fact1584 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact1623 : Countable (sp7) :=
  propLogic30 _ _ fact1586 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact1624 : FirstCountableTopology (sp7) :=
  propLogic30 _ _ fact1588 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact1625 : SecondCountableTopology (sp7) :=
  propLogic30 _ _ fact1590 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact1626 : BaireSpace (sp7) :=
  propLogic30 _ _ fact1592 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact1627 : T0Space (sp7) :=
  propLogic30 _ _ fact1594 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact1628 : TopologyByExample.TDSpace (sp24) :=
  propLogic30 _ _ fact1595 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1629 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3503 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1630 : Nonempty (sp51) := by
  have h3504 : Nonempty TopologyByExample.KhalimskyLine := condition1629
  let : Nonempty TopologyByExample.KhalimskyLine := h3504
  have h3502 : Nonempty (sp51) := inferInstance
  exact h3502
private theorem fact1631 : ¬(T1Space (sp24)) :=
  have _h3505 : Nonempty (sp51) := condition1630
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact1632 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3508 : Nonempty (sp51) := condition1630
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact1633 : ¬(T2Space (sp24)) :=
  have _h3511 : Nonempty (sp51) := condition1630
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact1634 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic28 _ _ fact1558 («conditional_rule.open-extension-d-space» (X := (sp51)))
private theorem fact1635 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic28 _ _ fact1560 («conditional_rule.open-extension-well-filtered» (X := (sp51)))
private theorem fact1636 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic28 _ _ fact1562 («conditional_rule.open-extension-sober» (X := (sp51)))
private theorem fact1637 : AlexandrovDiscrete (sp24) :=
  propLogic30 _ _ fact1599 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact1638 : TopologyByExample.ScottTopologySpace (sp24) :=
  propLogic30 _ _ fact1565 («conditional_rule.open-extension-scott» (X := (sp51)))
private theorem fact1639 : TopologyByExample.BSpace (sp24) :=
  propLogic30 _ _ fact1567 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact1640 : TopologyByExample.CSpace (sp24) :=
  propLogic30 _ _ fact1569 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact1641 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic30 _ _ fact1571 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact1642 : CompactSpace (sp24) :=
  propLogic13 _ («conditional_rule.open-extension-compact» (X := (sp51)))
private theorem fact1643 : LocallyCompactSpace (sp24) :=
  propLogic30 _ _ fact1575 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact1644 : PrespectralSpace (sp24) :=
  propLogic30 _ _ fact1577 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact1645 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic30 _ _ fact1579 («conditional_rule.open-extension-coherent» (X := (sp51)))
private theorem fact1646 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic28 _ _ fact1581 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact1647 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3540 : Nonempty (sp51) := condition1630
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1648 : ¬(Finite (sp24)) :=
  propLogic28 _ _ fact1601 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact1649 : Countable (sp24) :=
  propLogic30 _ _ fact1585 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact1650 : FirstCountableTopology (sp24) :=
  propLogic30 _ _ fact1587 («conditional_rule.open-extension-first-countable» (X := (sp51)))
private theorem fact1651 : SecondCountableTopology (sp24) :=
  propLogic30 _ _ fact1589 («conditional_rule.open-extension-second-countable» (X := (sp51)))
private theorem fact1652 : BaireSpace (sp24) :=
  propLogic30 _ _ fact1591 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact1653 : T0Space (sp24) :=
  propLogic30 _ _ fact1593 («conditional_rule.open-extension-t0» (X := (sp51)))
private theorem fact1654 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic25 _ _ _ Shared02.fact44 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1655 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact332 Shared03.fact304 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1656 : TopologyByExample.BSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact904 Shared03.fact290 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1657 : TopologyByExample.CSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact905 Shared03.fact292 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1658 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact907 Shared03.fact298 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1659 : CompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact901 Shared03.fact295 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1660 : LocallyCompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact906 Shared03.fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1661 : PrespectralSpace (sp49) :=
  propLogic72 _ _ _ Shared02.fact328 Shared03.fact296 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1662 : TopologicalSpace.NoetherianSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact897 Shared03.fact293 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1663 : ¬(Finite (sp49)) :=
  propLogic25 _ _ _ Shared02.fact110 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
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
theorem witness72 : (TopologyByExample.TDSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T1Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (T2Space TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.DSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(CompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(PrespectralSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraSparse.EnumeratedLimit) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Finite TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(Countable TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraSparse.EnumeratedLimit)) ∧ (¬(BaireSpace TopologyByExample.MisraSparse.EnumeratedLimit)) := ⟨Shared02.fact288, Shared02.fact287, Shared02.fact294, Shared02.fact286, Shared02.fact309, Shared02.fact319, Shared02.fact304, Shared02.fact285, Shared02.fact314, Shared02.fact290, Shared02.fact289, Shared02.fact305, Shared02.fact298, Shared02.fact302, Shared02.fact303, Shared02.fact295, Shared02.fact313, Shared02.fact320, Shared02.fact311, Shared02.fact308, Shared02.fact312, Shared02.fact315, Shared02.fact293⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises72 : Core.studyRow (TopologyByExample.MisraSparse.EnumeratedLimit) = (fun i ↦ (32895 : Nat).testBit i.val) :=
  Core.mk_realises 32895 (dec_true Shared02.fact288) (dec_true Shared02.fact287) (dec_true Shared02.fact294) (dec_true Shared02.fact286) (dec_true Shared02.fact309) (dec_true Shared02.fact319) (dec_true Shared02.fact304) (dec_false Shared02.fact285) (dec_false Shared02.fact314) (dec_false Shared02.fact290) (dec_false Shared02.fact289) (dec_false Shared02.fact305) (dec_false Shared02.fact298) (dec_false Shared02.fact302) (dec_false Shared02.fact303) (dec_true Shared02.fact295) (dec_false Shared02.fact313) (dec_false Shared02.fact320) (dec_false Shared02.fact311) (dec_false Shared02.fact308) (dec_false Shared02.fact312) (dec_false Shared02.fact315) (dec_false Shared02.fact293)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow72 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraSparse.EnumeratedLimit), inferInstance, Shared02.fact316, realises72⟩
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
-- 00000000000000010001000: sum(johnstone-dcpo, nat-upper-closed-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness166 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises166 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) = (fun i ↦ (557056 : Nat).testBit i.val) :=
  Core.mk_realises 557056 (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow166 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)), inferInstance, fact401, realises166⟩
-- 00000000000010010001000: open-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness182 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact402, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises182 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (561152 : Nat).testBit i.val) :=
  Core.mk_realises 561152 (dec_false fact402) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow182 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact427, realises182⟩
-- 00000000111111111001110: sum(nat-top-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness496 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1080, Shared01.fact1082, Shared01.fact1071, Shared01.fact1083, Shared01.fact1069, Shared01.fact1084, Shared01.fact1079, Shared01.fact1059, Shared01.fact1075, Shared01.fact1060, Shared01.fact1062, Shared01.fact1067, Shared01.fact1065, Shared01.fact1072, Shared01.fact1066, Shared01.fact1064, fact428, Shared01.fact1085, fact429, Shared01.fact1068, Shared01.fact1070, Shared01.fact1076, Shared01.fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises496 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  Core.mk_realises 3800832 (dec_false Shared01.fact1080) (dec_false Shared01.fact1082) (dec_false Shared01.fact1071) (dec_false Shared01.fact1083) (dec_false Shared01.fact1069) (dec_false Shared01.fact1084) (dec_false Shared01.fact1079) (dec_false Shared01.fact1059) (dec_true Shared01.fact1075) (dec_true Shared01.fact1060) (dec_true Shared01.fact1062) (dec_true Shared01.fact1067) (dec_true Shared01.fact1065) (dec_true Shared01.fact1072) (dec_true Shared01.fact1066) (dec_true Shared01.fact1064) (dec_true fact428) (dec_false Shared01.fact1085) (dec_false fact429) (dec_true Shared01.fact1068) (dec_true Shared01.fact1070) (dec_true Shared01.fact1076) (dec_false Shared01.fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow496 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1081, realises496⟩
-- 10000001111111111001110: nat-upper-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness497 : (TopologyByExample.TDSpace TopologyByExample.NatUpperSpace) ∧ (¬(T1Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace)) ∧ (¬(T2Space TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace) ∧ (CompactSpace TopologyByExample.NatUpperSpace) ∧ (LocallyCompactSpace TopologyByExample.NatUpperSpace) ∧ (PrespectralSpace TopologyByExample.NatUpperSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace)) ∧ (¬(Finite TopologyByExample.NatUpperSpace)) ∧ (Countable TopologyByExample.NatUpperSpace) ∧ (FirstCountableTopology TopologyByExample.NatUpperSpace) ∧ (SecondCountableTopology TopologyByExample.NatUpperSpace) ∧ (¬(BaireSpace TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact350, Shared03.fact515, Shared03.fact693, Shared03.fact704, Shared03.fact333, Shared03.fact347, Shared03.fact348, Shared03.fact314, Shared03.fact941, Shared03.fact316, Shared03.fact319, Shared03.fact329, Shared03.fact324, Shared03.fact328, Shared03.fact326, Shared03.fact322, Shared03.fact321, Shared03.fact708, Shared03.fact335, Shared03.fact331, Shared03.fact337, Shared03.fact344, Shared03.fact680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises497 : Core.studyRow (TopologyByExample.NatUpperSpace) = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  Core.mk_realises 3800961 (dec_true Shared03.fact350) (dec_false Shared03.fact515) (dec_false Shared03.fact693) (dec_false Shared03.fact704) (dec_false Shared03.fact333) (dec_false Shared03.fact347) (dec_false Shared03.fact348) (dec_true Shared03.fact314) (dec_true Shared03.fact941) (dec_true Shared03.fact316) (dec_true Shared03.fact319) (dec_true Shared03.fact329) (dec_true Shared03.fact324) (dec_true Shared03.fact328) (dec_true Shared03.fact326) (dec_true Shared03.fact322) (dec_true Shared03.fact321) (dec_false Shared03.fact708) (dec_false Shared03.fact335) (dec_true Shared03.fact331) (dec_true Shared03.fact337) (dec_true Shared03.fact344) (dec_false Shared03.fact680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow497 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3800961 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact346, realises497⟩
-- 00000000000000000000001: closed-extension(sum(misra-e0, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness499 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises499 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  Core.mk_realises 4194304 (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow499 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194304 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact453, realises499⟩
-- 10000000000000000000001: sum(misra-e0, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness500 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises500 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  Core.mk_realises 4194305 (dec_true fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow500 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194305 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact478, realises500⟩
-- 10001000000000000000001: sum(misra-e0, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness502 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises502 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  Core.mk_realises 4194321 (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow502 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact502, realises502⟩
-- 11001000000000000000001: sum(misra-e0, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness503 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises503 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  Core.mk_realises 4194323 (dec_true fact503) (dec_true fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow503 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194323 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact526, realises503⟩
-- 00001110000000000000001: sum(misra-e0, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness507 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) := ⟨fact527, fact528, fact529, fact530, fact531, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises507 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  Core.mk_realises 4194416 (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_true fact533) (dec_true fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_true fact550)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow507 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194416 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact551, realises507⟩
-- 10001110000000000000001: product(misra-e0, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness508 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact552, fact553, fact554, fact555, fact556, fact558, fact557, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises508 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  Core.mk_realises 4194417 (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_true fact558) (dec_true fact557) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow508 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact575, realises508⟩
-- 11001110000000000000001: product(misra-e0, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness509 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact576, fact577, fact578, fact579, fact580, fact582, fact581, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises509 : Core.studyRow ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  Core.mk_realises 4194419 (dec_true fact576) (dec_true fact577) (dec_false fact578) (dec_false fact579) (dec_true fact580) (dec_true fact582) (dec_true fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow509 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194419 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact599, realises509⟩
-- 00000000000010000000001: closed-extension(open-extension(sum(misra-e0, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness513 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact600, fact602, fact604, fact608, fact601, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact603, fact619, fact626, fact627, fact628, fact624, fact629, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises513 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  Core.mk_realises 4198400 (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact608) (dec_false fact601) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact603) (dec_false fact619) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact624) (dec_false fact629) (dec_true fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow513 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact631, realises513⟩
-- 10001110000010000000001: open-extension(product(misra-e0, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness521 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact632, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises521 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  Core.mk_realises 4198513 (dec_true fact632) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_true fact655)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow521 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198513 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact656, realises521⟩
-- 00000000000000010000001: closed-extension(sum(misra-e0, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness578 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises578 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  Core.mk_realises 4227072 (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow578 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227072 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact680, realises578⟩
-- 10000000000000010000001: sum(misra-e0, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness579 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises579 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  Core.mk_realises 4227073 (dec_true fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow579 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227073 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact704, realises579⟩
-- 10001000000000010000001: sum(misra-e0, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness581 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises581 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  Core.mk_realises 4227089 (dec_true fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow581 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact728, realises581⟩
-- 11001000000000010000001: sum(misra-e0, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness582 : (TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) := ⟨fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises582 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  Core.mk_realises 4227091 (dec_true fact729) (dec_true fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow582 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227091 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)), inferInstance, fact752, realises582⟩
-- 00001110000000010000001: sum(misra-e0, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness587 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises587 : Core.studyRow ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  Core.mk_realises 4227184 (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow587 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227184 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraE0) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact776, realises587⟩
-- 10001110000000010000001: closed-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness588 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0))) := ⟨fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises588 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  Core.mk_realises 4227185 (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow588 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.MisraE0)), inferInstance, fact800, realises588⟩
-- 11111110000000010000001: misra-e0
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness591 : (TopologyByExample.TDSpace TopologyByExample.MisraE0) ∧ (T1Space TopologyByExample.MisraE0) ∧ (TopologyByExample.KCSpace TopologyByExample.MisraE0) ∧ (T2Space TopologyByExample.MisraE0) ∧ (TopologyByExample.DSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MisraE0) ∧ (TopologyByExample.SoberSpace TopologyByExample.MisraE0) ∧ (¬(AlexandrovDiscrete TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MisraE0)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MisraE0)) ∧ (¬(CompactSpace TopologyByExample.MisraE0)) ∧ (¬(LocallyCompactSpace TopologyByExample.MisraE0)) ∧ (¬(PrespectralSpace TopologyByExample.MisraE0)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MisraE0) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MisraE0)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.MisraE0)) ∧ (¬(Finite TopologyByExample.MisraE0)) ∧ (¬(Countable TopologyByExample.MisraE0)) ∧ (¬(FirstCountableTopology TopologyByExample.MisraE0)) ∧ (¬(SecondCountableTopology TopologyByExample.MisraE0)) ∧ (BaireSpace TopologyByExample.MisraE0) := ⟨fact14, fact8, fact17, fact7, fact85, fact532, fact28, fact12, fact15, fact24, fact26, fact32, fact35, fact31, fact23, fact222, fact40, fact22, fact45, fact48, fact51, fact53, fact476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises591 : Core.studyRow (TopologyByExample.MisraE0) = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  Core.mk_realises 4227199 (dec_true fact14) (dec_true fact8) (dec_true fact17) (dec_true fact7) (dec_true fact85) (dec_true fact532) (dec_true fact28) (dec_false fact12) (dec_false fact15) (dec_false fact24) (dec_false fact26) (dec_false fact32) (dec_false fact35) (dec_false fact31) (dec_false fact23) (dec_true fact222) (dec_false fact40) (dec_false fact22) (dec_false fact45) (dec_false fact48) (dec_false fact51) (dec_false fact53) (dec_true fact476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow591 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227199 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MisraE0), inferInstance, fact19, realises591⟩
-- 00000000000010010000001: closed-extension(open-extension(sum(misra-e0, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness595 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact801, fact803, fact805, fact809, fact802, fact804, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact827, fact828, fact829, fact825, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises595 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  Core.mk_realises 4231168 (dec_false fact801) (dec_false fact803) (dec_false fact805) (dec_false fact809) (dec_false fact802) (dec_false fact804) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact825) (dec_false fact830) (dec_true fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow595 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact832, realises595⟩
-- 10001000000010010000001: open-extension(sum(misra-e0, cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness598 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ)))) := ⟨fact833, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises598 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))) = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  Core.mk_realises 4231185 (dec_true fact833) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow598 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MisraE0) ⊕ (CofiniteTopology ℝ))), inferInstance, fact857, realises598⟩
-- 10001110000010010000001: open-extension(misra-e0)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness603 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MisraE0))) := ⟨fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises603 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MisraE0)) = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  Core.mk_realises 4231281 (dec_true fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_true fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow603 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231281 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MisraE0)), inferInstance, fact881, realises603⟩
-- 00000000000000010001001: closed-extension(sum(johnstone-dcpo, nat-upper-closed-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness703 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) := ⟨fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises703 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  Core.mk_realises 4751360 (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow703 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))), inferInstance, fact905, realises703⟩
-- 11001110000000010001001: sum(metric-fan, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness711 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises711 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  Core.mk_realises 4751475 (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_true fact911) (dec_true fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow711 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4751475 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact929, realises711⟩
-- 00000000000010010001001: closed-extension(open-extension(sum(johnstone-dcpo, nat-upper-closed-extension)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness716 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))))) := ⟨fact930, fact932, fact934, fact938, fact931, fact933, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact956, fact957, fact958, fact954, fact959, fact960⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises716 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  Core.mk_realises 4755456 (dec_false fact930) (dec_false fact932) (dec_false fact934) (dec_false fact938) (dec_false fact931) (dec_false fact933) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_false fact954) (dec_false fact959) (dec_true fact960)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow716 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4755456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)))), inferInstance, fact961, realises716⟩
-- 11111110000000010100101: michael-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness884 : (TopologyByExample.TDSpace TopologyByExample.MichaelLine) ∧ (T1Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.KCSpace TopologyByExample.MichaelLine) ∧ (T2Space TopologyByExample.MichaelLine) ∧ (TopologyByExample.DSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MichaelLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.MichaelLine) ∧ (¬(AlexandrovDiscrete TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MichaelLine)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(CompactSpace TopologyByExample.MichaelLine)) ∧ (¬(LocallyCompactSpace TopologyByExample.MichaelLine)) ∧ (¬(PrespectralSpace TopologyByExample.MichaelLine)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MichaelLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MichaelLine)) ∧ (ZeroDimensionalSpace TopologyByExample.MichaelLine) ∧ (¬(Finite TopologyByExample.MichaelLine)) ∧ (¬(Countable TopologyByExample.MichaelLine)) ∧ (FirstCountableTopology TopologyByExample.MichaelLine) ∧ (¬(SecondCountableTopology TopologyByExample.MichaelLine)) ∧ (BaireSpace TopologyByExample.MichaelLine) := ⟨fact965, fact964, fact966, fact963, fact967, fact968, fact969, fact972, fact973, fact975, fact974, fact976, fact977, fact971, fact978, fact979, fact980, fact981, fact983, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises884 : Core.studyRow (TopologyByExample.MichaelLine) = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  Core.mk_realises 5406847 (dec_true fact965) (dec_true fact964) (dec_true fact966) (dec_true fact963) (dec_true fact967) (dec_true fact968) (dec_true fact969) (dec_false fact972) (dec_false fact973) (dec_false fact975) (dec_false fact974) (dec_false fact976) (dec_false fact977) (dec_false fact971) (dec_false fact978) (dec_true fact979) (dec_false fact980) (dec_true fact981) (dec_false fact983) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow884 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5406847 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MichaelLine), inferInstance, fact990, realises884⟩
-- 11001110000000000000111: product(metric-fan, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness894 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact798, fact991, fact993, fact994, Shared02.fact786, Shared02.fact801, Shared02.fact796, Shared02.fact764, Shared02.fact792, Shared02.fact765, Shared02.fact772, Shared02.fact781, fact995, Shared02.fact790, Shared02.fact776, Shared02.fact773, Shared02.fact791, fact996, Shared02.fact787, Shared02.fact782, Shared02.fact789, Shared02.fact795, Shared02.fact771⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises894 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  Core.mk_realises 7340147 (dec_true Shared02.fact798) (dec_true fact991) (dec_false fact993) (dec_false fact994) (dec_true Shared02.fact786) (dec_true Shared02.fact801) (dec_true Shared02.fact796) (dec_false Shared02.fact764) (dec_false Shared02.fact792) (dec_false Shared02.fact765) (dec_false Shared02.fact772) (dec_false Shared02.fact781) (dec_false fact995) (dec_false Shared02.fact790) (dec_false Shared02.fact776) (dec_false Shared02.fact773) (dec_false Shared02.fact791) (dec_false fact996) (dec_false Shared02.fact787) (dec_false Shared02.fact782) (dec_true Shared02.fact789) (dec_true Shared02.fact795) (dec_true Shared02.fact771)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow894 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340147 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact800, realises894⟩
-- 00000000000101100000111: sum(nat-top-scott, sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness927 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact997, fact998, fact999, fact1000, fact1002, fact1004, fact1006, fact1007, fact1011, fact1014, fact1017, fact1020, fact1022, fact1025, fact1028, fact1030, fact1032, fact1033, fact1034, fact1037, fact1039, fact1041, fact1043⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises927 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  Core.mk_realises 7366656 (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1002) (dec_false fact1004) (dec_false fact1006) (dec_false fact1007) (dec_false fact1011) (dec_false fact1014) (dec_false fact1017) (dec_true fact1020) (dec_false fact1022) (dec_true fact1025) (dec_true fact1028) (dec_false fact1030) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1037) (dec_true fact1039) (dec_true fact1041) (dec_true fact1043)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow927 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1045, realises927⟩
-- 10000000000101100000111: sum(khalimsky-line, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness928 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1046, fact1047, fact1048, fact1049, fact1001, fact1003, fact1005, fact1051, fact1010, fact1013, fact1016, fact1019, fact1021, fact1024, fact1027, fact1029, fact1031, fact1052, fact1053, fact1036, fact1038, fact1040, fact1042⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises928 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  Core.mk_realises 7366657 (dec_true fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1001) (dec_false fact1003) (dec_false fact1005) (dec_false fact1051) (dec_false fact1010) (dec_false fact1013) (dec_false fact1016) (dec_true fact1019) (dec_false fact1021) (dec_true fact1024) (dec_true fact1027) (dec_false fact1029) (dec_false fact1031) (dec_false fact1052) (dec_false fact1053) (dec_false fact1036) (dec_true fact1038) (dec_true fact1040) (dec_true fact1042)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow928 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1044, realises928⟩
-- 00000000000111100000111: sum(nat-top-scott, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness939 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1067, fact1068, fact1069, fact1070, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises939 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  Core.mk_realises 7370752 (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1067) (dec_true fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_true fact1078)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow939 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1079, realises939⟩
-- 10000000000111100000111: product(nat-two-tops-alexandrov, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness940 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨Shared02.fact820, Shared02.fact823, Shared02.fact811, Shared02.fact824, Shared02.fact807, Shared02.fact825, Shared02.fact818, fact1050, fact1009, fact1012, fact1015, fact1018, fact1066, fact1023, fact1026, Shared02.fact805, fact1071, fact1080, fact1081, fact1035, Shared02.fact810, Shared02.fact814, Shared02.fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises940 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  Core.mk_realises 7370753 (dec_true Shared02.fact820) (dec_false Shared02.fact823) (dec_false Shared02.fact811) (dec_false Shared02.fact824) (dec_false Shared02.fact807) (dec_false Shared02.fact825) (dec_false Shared02.fact818) (dec_false fact1050) (dec_false fact1009) (dec_false fact1012) (dec_false fact1015) (dec_true fact1018) (dec_true fact1066) (dec_true fact1023) (dec_true fact1026) (dec_false Shared02.fact805) (dec_false fact1071) (dec_false fact1080) (dec_false fact1081) (dec_false fact1035) (dec_true Shared02.fact810) (dec_true Shared02.fact814) (dec_true Shared02.fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow940 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7370753 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact821, realises940⟩
-- 00000000000000000001111: sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1015 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1083, fact1085, fact1087, fact1089, fact1091, fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1105, fact1106, fact1108, fact1109, fact1111, fact1113, fact1115, fact1117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1015 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  Core.mk_realises 7864320 (dec_false fact1083) (dec_false fact1085) (dec_false fact1087) (dec_false fact1089) (dec_false fact1091) (dec_false fact1093) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1105) (dec_false fact1106) (dec_false fact1108) (dec_false fact1109) (dec_true fact1111) (dec_true fact1113) (dec_true fact1115) (dec_true fact1117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1015 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864320 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1119, realises1015⟩
-- 10000000000000000001111: sum(metric-fan, product(closed-ray-bounded-rationals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1016 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1016 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  Core.mk_realises 7864321 (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1016 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864321 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact1143, realises1016⟩
-- 00001110000000000001111: sum(metric-fan, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1019 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1019 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  Core.mk_realises 7864432 (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_true fact1164) (dec_true fact1165) (dec_true fact1166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1019 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1167, realises1019⟩
-- 10001110000000000001111: product(metric-fan, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1020 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1168, fact1169, fact1170, fact1171, fact1172, fact1174, fact1173, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1020 : Core.studyRow ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  Core.mk_realises 7864433 (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_true fact1174) (dec_true fact1173) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_true fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1020 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864433 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1191, realises1020⟩
-- 11001110000000000001111: sum(metric-fan, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1021 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1021 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  Core.mk_realises 7864435 (dec_true fact1192) (dec_true fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_true fact1197) (dec_true fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1021 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864435 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1215, realises1021⟩
-- 00000000000010000001111: open-extension(sum(metric-fan, sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1022 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1216, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1022 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  Core.mk_realises 7868416 (dec_false fact1216) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1022 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868416 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1240, realises1022⟩
-- 10000000000010000001111: sum(nat-two-tops-alexandrov, open-extension(product(metric-fan, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1023 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1250, fact1252, fact1254, fact1256, fact1258, fact1260, fact1262, fact1264, fact1266, fact1268, fact1269, fact1270, fact1272, fact1274, fact1276, fact1278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1023 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  Core.mk_realises 7868417 (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1250) (dec_false fact1252) (dec_false fact1254) (dec_false fact1256) (dec_false fact1258) (dec_true fact1260) (dec_false fact1262) (dec_false fact1264) (dec_false fact1266) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1272) (dec_true fact1274) (dec_true fact1276) (dec_true fact1278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1023 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868417 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1280, realises1023⟩
-- 00001110000010000001111: open-extension(sum(metric-fan, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1026 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1281, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1026 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  Core.mk_realises 7868528 (dec_false fact1281) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1026 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868528 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1305, realises1026⟩
-- 10001110000010000001111: open-extension(sum(metric-fan, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1027 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1306, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1027 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  Core.mk_realises 7868529 (dec_true fact1306) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_true fact1311) (dec_true fact1312) (dec_true fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1027 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868529 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1330, realises1027⟩
-- 00000000111101100001111: sum(nat-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1039 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1341, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1039 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  Core.mk_realises 7892736 (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_true fact1341) (dec_true fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1039 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1356, realises1039⟩
-- 10000001111101100001111: sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1041 : (TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact1357, Shared03.fact1016, Shared03.fact1000, Shared03.fact1017, Shared03.fact995, Shared03.fact1018, Shared03.fact1012, fact1358, Shared03.fact1008, fact1340, fact1342, Shared03.fact991, Shared03.fact985, Shared03.fact1002, Shared03.fact988, Shared03.fact983, Shared03.fact1004, Shared03.fact1019, Shared03.fact996, Shared03.fact994, Shared03.fact999, Shared03.fact1011, Shared03.fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1041 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  Core.mk_realises 7892865 (dec_true fact1357) (dec_false Shared03.fact1016) (dec_false Shared03.fact1000) (dec_false Shared03.fact1017) (dec_false Shared03.fact995) (dec_false Shared03.fact1018) (dec_false Shared03.fact1012) (dec_true fact1358) (dec_true Shared03.fact1008) (dec_true fact1340) (dec_true fact1342) (dec_true Shared03.fact991) (dec_false Shared03.fact985) (dec_true Shared03.fact1002) (dec_true Shared03.fact988) (dec_false Shared03.fact983) (dec_false Shared03.fact1004) (dec_false Shared03.fact1019) (dec_false Shared03.fact996) (dec_true Shared03.fact994) (dec_true Shared03.fact999) (dec_true Shared03.fact1011) (dec_true Shared03.fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1041 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7892865 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, Shared03.fact1015, realises1041⟩
-- 00000000111111100001111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1054 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1082, fact1084, fact1086, fact1088, fact1090, fact1092, fact1094, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1104, fact1367, fact1107, fact1368, fact1110, fact1112, fact1114, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1054 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  Core.mk_realises 7896832 (dec_false fact1082) (dec_false fact1084) (dec_false fact1086) (dec_false fact1088) (dec_false fact1090) (dec_false fact1092) (dec_false fact1094) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_false fact1104) (dec_false fact1367) (dec_false fact1107) (dec_false fact1368) (dec_true fact1110) (dec_true fact1112) (dec_true fact1114) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1054 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896832 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1118, realises1054⟩
-- 10000001111111100001111: sum(poset-two-zeros, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1056 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1056 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  Core.mk_realises 7896961 (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1056 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7896961 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1392, realises1056⟩
-- 00000000000000010001111: sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1058 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1394, fact1396, fact1398, fact1400, fact1402, fact1404, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1416, fact1417, fact1419, fact1420, fact1422, fact1424, fact1426, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1058 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  Core.mk_realises 7897088 (dec_false fact1394) (dec_false fact1396) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1404) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_true fact1416) (dec_false fact1417) (dec_false fact1419) (dec_false fact1420) (dec_true fact1422) (dec_true fact1424) (dec_true fact1426) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1058 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897088 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1430, realises1058⟩
-- 10000000000000010001111: sum(metric-fan, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1059 : (TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1059 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  Core.mk_realises 7897089 (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1059 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897089 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1454, realises1059⟩
-- 00001110000000010001111: sum(metric-fan, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1062 : (¬(TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1062 : Core.studyRow ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  Core.mk_realises 7897200 (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1062 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1478, realises1062⟩
-- 00000000000010010001111: open-extension(sum(metric-fan, sum(nat-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1065 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1479, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1065 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  Core.mk_realises 7901184 (dec_false fact1479) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1065 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901184 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1503, realises1065⟩
-- 10000000000010010001111: open-extension(sum(metric-fan, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1066 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1504, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1066 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  Core.mk_realises 7901185 (dec_true fact1504) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1066 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901185 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1528, realises1066⟩
-- 00001110000010010001111: open-extension(sum(metric-fan, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1069 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1529, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1069 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  Core.mk_realises 7901296 (dec_false fact1529) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1069 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.MetricFan) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1553, realises1069⟩
-- 00000000111101110001111: sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1081 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1554, fact1555, fact1556, fact1557, fact1559, fact1561, fact1563, fact1564, fact1566, fact1568, fact1570, fact1572, fact1574, fact1576, fact1578, fact1580, fact1582, fact1583, fact1584, fact1586, fact1588, fact1590, fact1592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1081 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  Core.mk_realises 7925504 (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1559) (dec_false fact1561) (dec_false fact1563) (dec_false fact1564) (dec_true fact1566) (dec_true fact1568) (dec_true fact1570) (dec_true fact1572) (dec_false fact1574) (dec_true fact1576) (dec_true fact1578) (dec_true fact1580) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1586) (dec_true fact1588) (dec_true fact1590) (dec_true fact1592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1081 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925504 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1594, realises1081⟩
-- 10000001111101110001111: sum(khalimsky-line, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1083 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1595, fact1596, fact1597, fact1598, fact1558, fact1560, fact1562, fact1599, fact1565, fact1567, fact1569, fact1571, fact1573, fact1575, fact1577, fact1579, fact1581, fact1600, fact1601, fact1585, fact1587, fact1589, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1083 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  Core.mk_realises 7925633 (dec_true fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1558) (dec_false fact1560) (dec_false fact1562) (dec_true fact1599) (dec_true fact1565) (dec_true fact1567) (dec_true fact1569) (dec_true fact1571) (dec_false fact1573) (dec_true fact1575) (dec_true fact1577) (dec_true fact1579) (dec_false fact1581) (dec_false fact1600) (dec_false fact1601) (dec_true fact1585) (dec_true fact1587) (dec_true fact1589) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1083 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925633 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1593, realises1083⟩
-- 00000000111111110001111: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1095 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1602, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1095 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  Core.mk_realises 7929600 (dec_false fact1602) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1095 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929600 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1627, realises1095⟩
-- 10000001111111110001111: open-extension(sum(khalimsky-line, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1097 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1628, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1097 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  Core.mk_realises 7929729 (dec_true fact1628) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1097 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1653, realises1097⟩
-- 10000001011111111001111: nat-upper-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1107 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace))) ∧ (Countable (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace)) := ⟨Shared03.fact351, Shared03.fact353, Shared03.fact340, Shared03.fact354, Shared03.fact334, Shared03.fact355, Shared03.fact349, Shared03.fact315, Shared03.fact343, Shared03.fact317, Shared03.fact320, Shared03.fact330, Shared03.fact325, Shared03.fact341, Shared03.fact327, Shared03.fact323, Shared03.fact342, Shared03.fact356, Shared03.fact336, Shared03.fact332, Shared03.fact338, Shared03.fact345, Shared03.fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1107 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace) = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  Core.mk_realises 7995009 (dec_true Shared03.fact351) (dec_false Shared03.fact353) (dec_false Shared03.fact340) (dec_false Shared03.fact354) (dec_false Shared03.fact334) (dec_false Shared03.fact355) (dec_false Shared03.fact349) (dec_true Shared03.fact315) (dec_false Shared03.fact343) (dec_true Shared03.fact317) (dec_true Shared03.fact320) (dec_true Shared03.fact330) (dec_true Shared03.fact325) (dec_true Shared03.fact341) (dec_true Shared03.fact327) (dec_true Shared03.fact323) (dec_true Shared03.fact342) (dec_false Shared03.fact356) (dec_false Shared03.fact336) (dec_true Shared03.fact332) (dec_true Shared03.fact338) (dec_true Shared03.fact345) (dec_true Shared03.fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.NatUpperSpace), inferInstance, Shared03.fact352, realises1107⟩
-- 00000000111111111001111: sum(nat-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1393, fact1395, fact1397, fact1399, fact1401, fact1403, fact1405, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1415, fact1662, fact1418, fact1663, fact1421, fact1423, fact1425, fact1427⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1108 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  Core.mk_realises 7995136 (dec_false fact1393) (dec_false fact1395) (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1403) (dec_false fact1405) (dec_false fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1415) (dec_true fact1662) (dec_false fact1418) (dec_false fact1663) (dec_true fact1421) (dec_true fact1423) (dec_true fact1425) (dec_true fact1427)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1429, realises1108⟩
-- 00001110111111111001111: nat-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1109 : (¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T1Space TopologyByExample.NatTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(T2Space TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace) ∧ (CompactSpace TopologyByExample.NatTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTopScottSpace) ∧ (PrespectralSpace TopologyByExample.NatTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace)) ∧ (¬(Finite TopologyByExample.NatTopScottSpace)) ∧ (Countable TopologyByExample.NatTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.NatTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.NatTopScottSpace) ∧ (BaireSpace TopologyByExample.NatTopScottSpace) := ⟨Shared03.fact924, Shared02.fact333, Shared02.fact331, Shared02.fact334, Shared02.fact321, Shared02.fact323, Shared02.fact322, Shared02.fact44, Shared02.fact332, Shared03.fact904, Shared03.fact905, Shared03.fact907, Shared03.fact901, Shared03.fact906, Shared02.fact328, Shared02.fact326, Shared03.fact897, Shared02.fact336, Shared02.fact110, Shared03.fact910, Shared02.fact330, Shared02.fact329, Shared02.fact324⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1109 : Core.studyRow (TopologyByExample.NatTopScottSpace) = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  Core.mk_realises 7995248 (dec_false Shared03.fact924) (dec_false Shared02.fact333) (dec_false Shared02.fact331) (dec_false Shared02.fact334) (dec_true Shared02.fact321) (dec_true Shared02.fact323) (dec_true Shared02.fact322) (dec_false Shared02.fact44) (dec_true Shared02.fact332) (dec_true Shared03.fact904) (dec_true Shared03.fact905) (dec_true Shared03.fact907) (dec_true Shared03.fact901) (dec_true Shared03.fact906) (dec_true Shared02.fact328) (dec_true Shared02.fact326) (dec_true Shared03.fact897) (dec_false Shared02.fact336) (dec_false Shared02.fact110) (dec_true Shared03.fact910) (dec_true Shared02.fact330) (dec_true Shared02.fact329) (dec_true Shared02.fact324)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1109 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995248 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTopScottSpace), inferInstance, Shared03.fact927, realises1109⟩
-- 10000001111111111001111: nat-two-tops-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1110 : (TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(T1Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(T2Space TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (CompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace)) ∧ (¬(Finite TopologyByExample.NatTwoTopsAlexSpace)) ∧ (Countable TopologyByExample.NatTwoTopsAlexSpace) ∧ (FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace) ∧ (BaireSpace TopologyByExample.NatTwoTopsAlexSpace) := ⟨Shared03.fact309, Shared03.fact310, Shared03.fact303, Shared03.fact311, Shared03.fact300, Shared03.fact307, Shared03.fact308, Shared03.fact289, Shared03.fact304, Shared03.fact290, Shared03.fact292, Shared03.fact298, Shared03.fact295, Shared03.fact297, Shared03.fact296, Shared03.fact294, Shared03.fact293, Shared03.fact313, Shared03.fact301, Shared03.fact299, Shared03.fact302, Shared03.fact305, Shared03.fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1110 : Core.studyRow (TopologyByExample.NatTwoTopsAlexSpace) = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  Core.mk_realises 7995265 (dec_true Shared03.fact309) (dec_false Shared03.fact310) (dec_false Shared03.fact303) (dec_false Shared03.fact311) (dec_false Shared03.fact300) (dec_false Shared03.fact307) (dec_false Shared03.fact308) (dec_true Shared03.fact289) (dec_true Shared03.fact304) (dec_true Shared03.fact290) (dec_true Shared03.fact292) (dec_true Shared03.fact298) (dec_true Shared03.fact295) (dec_true Shared03.fact297) (dec_true Shared03.fact296) (dec_true Shared03.fact294) (dec_true Shared03.fact293) (dec_false Shared03.fact313) (dec_false Shared03.fact301) (dec_true Shared03.fact299) (dec_true Shared03.fact302) (dec_true Shared03.fact305) (dec_true Shared03.fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1110 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7995265 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.NatTwoTopsAlexSpace), inferInstance, Shared03.fact306, realises1110⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
