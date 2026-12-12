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
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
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
Generated witness proof shard 09 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
private noncomputable abbrev sp2 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp3 := (WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp6 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp9 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp10 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp11 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp12 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp14 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp16 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp18 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp22 := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp29 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp32 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp34 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp37 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp38 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp42 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp43 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp44 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp46 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp50 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp51 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp52 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp57 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp63 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp66 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private noncomputable abbrev sp68 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact805 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact1 : ¬(T1Space (sp5)) :=
  propLogic74 _ _ _ Shared02.fact806 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact801 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact3 : ¬(T2Space (sp5)) :=
  propLogic74 _ _ _ Shared02.fact807 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact797 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact800 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic74 _ _ _ Shared02.fact788 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic76 _ _ _ fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact11 : TopologyByExample.CSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact603 Shared02.fact412 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact12 : TopologyByExample.CSpace (sp5) :=
  propLogic75 _ _ _ Shared02.fact792 fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact13 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact612 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact14 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic75 _ _ _ Shared02.fact796 fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact15 : ¬(CompactSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact794 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact16 : LocallyCompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact611 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact17 : LocallyCompactSpace (sp5) :=
  propLogic75 _ _ _ Shared02.fact795 fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact18 : ¬(PrespectralSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact19 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic74 _ _ _ Shared03.fact605 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic76 _ _ _ fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact802 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact808 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact23 : ¬(Finite (sp5)) :=
  propLogic74 _ _ _ Shared02.fact798 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact24 : ¬(Countable (sp5)) :=
  propLogic74 _ _ _ Shared02.fact787 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact25 : ¬(FirstCountableTopology (sp26)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact26 : ¬(FirstCountableTopology (sp5)) :=
  propLogic76 _ _ _ fact25 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact27 : ¬(SecondCountableTopology (sp26)) :=
  propLogic76 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact28 : ¬(SecondCountableTopology (sp5)) :=
  propLogic76 _ _ _ fact27 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact29 : ¬(BaireSpace (sp5)) :=
  propLogic74 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact30 : T0Space (sp26) :=
  propLogic75 _ _ _ Shared03.fact633 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact31 : T0Space (sp5) :=
  propLogic75 _ _ _ Shared02.fact785 fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp26)))
private theorem fact32 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact33 : ¬(T1Space (sp32)) :=
  propLogic76 _ _ _ Shared03.fact662 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact34 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact35 : ¬(T2Space (sp32)) :=
  propLogic76 _ _ _ Shared03.fact663 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact36 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact797 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact37 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact800 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact38 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact39 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic76 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact40 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic75 _ _ _ Shared02.fact803 Shared03.fact657 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact41 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact42 : TopologyByExample.CSpace (sp32) :=
  propLogic75 _ _ _ Shared02.fact792 Shared03.fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact43 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic75 _ _ _ Shared02.fact796 Shared03.fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact44 : ¬(CompactSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact794 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact45 : LocallyCompactSpace (sp32) :=
  propLogic75 _ _ _ Shared02.fact795 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact46 : ¬(PrespectralSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact47 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact647 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact48 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact656 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact49 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic76 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact50 : ¬(Finite (sp32)) :=
  propLogic76 _ _ _ Shared03.fact652 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact51 : ¬(Countable (sp32)) :=
  propLogic76 _ _ _ Shared03.fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact52 : ¬(FirstCountableTopology (sp32)) :=
  propLogic76 _ _ _ Shared03.fact653 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact53 : ¬(SecondCountableTopology (sp32)) :=
  propLogic76 _ _ _ Shared03.fact658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact54 : ¬(BaireSpace (sp32)) :=
  propLogic74 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact55 : T0Space (sp32) :=
  propLogic75 _ _ _ Shared02.fact785 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp59)))
private theorem fact56 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic43 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty TopologyByExample.RealScottSpace := by
  have h117 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nonempty (sp5) := by
  have h118 : Nonempty TopologyByExample.RealScottSpace := condition57
  let : Nonempty TopologyByExample.RealScottSpace := h118
  have h116 : Nonempty (sp5) := inferInstance
  exact h116
private theorem fact59 : ¬(T1Space (sp1)) :=
  have _h119 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h122 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact61 : ¬(T2Space (sp1)) :=
  have _h125 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact62 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic43 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic43 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic43 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact65 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic43 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact66 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic43 _ _ fact9 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic43 _ _ fact10 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact68 : TopologyByExample.CSpace (sp1) :=
  propLogic45 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic45 _ _ fact14 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact70 : CompactSpace (sp1) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact71 : LocallyCompactSpace (sp1) :=
  propLogic45 _ _ fact17 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact72 : ¬(PrespectralSpace (sp1)) :=
  propLogic43 _ _ fact18 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic43 _ _ fact20 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic43 _ _ fact21 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h154 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact76 : ¬(Finite (sp1)) :=
  propLogic43 _ _ fact23 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact77 : ¬(Countable (sp1)) :=
  propLogic43 _ _ fact24 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact78 : ¬(FirstCountableTopology (sp1)) :=
  propLogic43 _ _ fact26 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact79 : ¬(SecondCountableTopology (sp1)) :=
  propLogic43 _ _ fact28 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact80 : ¬(BaireSpace (sp1)) :=
  propLogic43 _ _ fact29 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact81 : T0Space (sp1) :=
  propLogic45 _ _ fact31 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic43 _ _ fact32 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nonempty (sp32) := by
  have h172 : Nonempty TopologyByExample.RealScottSpace := condition57
  let : Nonempty TopologyByExample.RealScottSpace := h172
  have h171 : Nonempty (sp32) := inferInstance
  exact h171
private theorem fact84 : ¬(T1Space (sp15)) :=
  have _h173 : Nonempty (sp32) := condition83
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact85 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h176 : Nonempty (sp32) := condition83
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact86 : ¬(T2Space (sp15)) :=
  have _h179 : Nonempty (sp32) := condition83
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact87 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic43 _ _ fact36 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact88 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic43 _ _ fact37 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact89 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic43 _ _ fact38 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact90 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic43 _ _ fact39 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact91 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic45 _ _ fact40 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact92 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic43 _ _ fact41 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact93 : TopologyByExample.CSpace (sp15) :=
  propLogic45 _ _ fact42 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic45 _ _ fact43 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact95 : CompactSpace (sp15) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact96 : LocallyCompactSpace (sp15) :=
  propLogic45 _ _ fact45 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact97 : ¬(PrespectralSpace (sp15)) :=
  propLogic43 _ _ fact46 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact98 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic43 _ _ fact47 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact99 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ fact48 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact100 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h208 : Nonempty (sp32) := condition83
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact101 : ¬(Finite (sp15)) :=
  propLogic43 _ _ fact50 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact102 : ¬(Countable (sp15)) :=
  propLogic43 _ _ fact51 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact103 : ¬(FirstCountableTopology (sp15)) :=
  propLogic43 _ _ fact52 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact104 : ¬(SecondCountableTopology (sp15)) :=
  propLogic43 _ _ fact53 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact105 : ¬(BaireSpace (sp15)) :=
  propLogic43 _ _ fact54 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact106 : T0Space (sp15) :=
  propLogic45 _ _ fact55 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact691 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact108 : ¬(T1Space (sp16)) :=
  propLogic42 _ _ _ Shared00.fact694 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact682 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact110 : ¬(T2Space (sp16)) :=
  propLogic42 _ _ _ Shared00.fact696 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact111 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact677 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact112 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact697 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact113 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact690 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact114 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic42 _ _ _ Shared00.fact659 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact115 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact685 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact116 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact660 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact117 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact663 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact118 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic44 _ _ _ Shared01.fact655 Shared00.fact674 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact119 : ¬(CompactSpace (sp16)) :=
  propLogic46 _ _ _ Shared01.fact643 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact120 : LocallyCompactSpace (sp16) :=
  propLogic44 _ _ _ Shared01.fact658 Shared00.fact683 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact121 : PrespectralSpace (sp16) :=
  propLogic44 _ _ _ Shared01.fact653 Shared00.fact670 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact122 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic46 _ _ _ Shared01.fact641 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact123 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic46 _ _ _ Shared01.fact659 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact124 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact125 : ¬(Finite (sp16)) :=
  propLogic42 _ _ _ Shared00.fact679 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact126 : ¬(Countable (sp16)) :=
  propLogic42 _ _ _ Shared00.fact675 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact127 : ¬(FirstCountableTopology (sp16)) :=
  propLogic42 _ _ _ Shared00.fact680 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact128 : ¬(SecondCountableTopology (sp16)) :=
  propLogic42 _ _ _ Shared00.fact686 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact129 : ¬(BaireSpace (sp16)) :=
  propLogic42 _ _ _ Shared00.fact662 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact130 : T0Space (sp16) :=
  propLogic44 _ _ _ Shared01.fact661 Shared00.fact692 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact131 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact590 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : ¬(T1Space (sp22)) :=
  propLogic48 _ _ _ Shared00.fact593 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact584 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : ¬(T2Space (sp22)) :=
  propLogic48 _ _ _ Shared00.fact595 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : TopologyByExample.DSpace (sp22) :=
  propLogic72 _ _ _ Shared00.fact580 Shared01.fact657 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact596 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact589 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic48 _ _ _ Shared00.fact560 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact586 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact561 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact567 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared00.fact576 Shared01.fact655 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(CompactSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact643 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : LocallyCompactSpace (sp22) :=
  propLogic72 _ _ _ Shared00.fact585 Shared01.fact658 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : PrespectralSpace (sp22) :=
  propLogic72 _ _ _ Shared00.fact573 Shared01.fact653 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact641 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic54 _ _ _ Shared01.fact659 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact599 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : ¬(Finite (sp22)) :=
  propLogic48 _ _ _ Shared00.fact581 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact150 : ¬(Countable (sp22)) :=
  propLogic48 _ _ _ Shared00.fact578 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : ¬(FirstCountableTopology (sp22)) :=
  propLogic48 _ _ _ Shared00.fact582 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact152 : ¬(SecondCountableTopology (sp22)) :=
  propLogic48 _ _ _ Shared00.fact588 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : ¬(BaireSpace (sp22)) :=
  propLogic48 _ _ _ Shared00.fact566 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact154 : T0Space (sp22) :=
  propLogic72 _ _ _ Shared00.fact591 Shared01.fact661 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic76 _ _ _ fact155 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact157 : ¬(T1Space (sp6)) :=
  propLogic42 _ _ _ Shared01.fact502 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(T1Space (sp3)) :=
  propLogic76 _ _ _ fact157 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact159 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact493 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic76 _ _ _ fact159 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact161 : ¬(T2Space (sp6)) :=
  propLogic42 _ _ _ Shared01.fact503 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(T2Space (sp3)) :=
  propLogic76 _ _ _ fact161 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact163 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact489 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic76 _ _ _ fact163 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact165 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact504 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact166 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic76 _ _ _ fact165 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact167 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact497 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact168 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic76 _ _ _ fact167 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic46 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact170 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic76 _ _ _ fact169 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact495 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic76 _ _ _ fact171 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact173 : TopologyByExample.BSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact598 Shared03.fact262 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact174 : TopologyByExample.BSpace (sp6) :=
  propLogic44 _ _ _ fact173 Shared01.fact471 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : TopologyByExample.BSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact77 fact174 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact176 : TopologyByExample.CSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact646 Shared01.fact477 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : TopologyByExample.CSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact80 fact176 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact178 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact649 Shared01.fact487 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact179 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact91 fact178 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact180 : ¬(CompactSpace (sp3)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact181 : LocallyCompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact655 Shared01.fact494 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact182 : LocallyCompactSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact90 fact181 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact183 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ Shared03.fact262 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact184 : PrespectralSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact609 fact183 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact185 : PrespectralSpace (sp6) :=
  propLogic44 _ _ _ fact184 Shared01.fact484 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : PrespectralSpace (sp3) :=
  propLogic75 _ _ _ Shared03.fact87 fact185 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact187 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact647 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic76 _ _ _ fact187 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact189 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact190 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact505 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact191 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic76 _ _ _ fact190 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact192 : ¬(Finite (sp3)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact193 : ¬(Countable (sp3)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact194 : ¬(FirstCountableTopology (sp6)) :=
  propLogic46 _ _ _ Shared03.fact653 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact195 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ _ fact194 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact196 : ¬(SecondCountableTopology (sp3)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact197 : ¬(BaireSpace (sp6)) :=
  propLogic42 _ _ _ Shared01.fact475 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(BaireSpace (sp3)) :=
  propLogic76 _ _ _ fact197 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact199 : T0Space (sp6) :=
  propLogic44 _ _ _ Shared03.fact661 Shared01.fact501 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : T0Space (sp3) :=
  propLogic75 _ _ _ Shared03.fact101 fact199 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact201 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic42 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic76 _ _ _ fact201 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact203 : ¬(T1Space (sp33)) :=
  propLogic46 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact204 : ¬(T1Space (sp18)) :=
  propLogic76 _ _ _ fact203 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic46 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact206 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic76 _ _ _ fact205 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact207 : ¬(T2Space (sp33)) :=
  propLogic46 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact208 : ¬(T2Space (sp18)) :=
  propLogic76 _ _ _ fact207 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact209 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic46 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact210 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic76 _ _ _ fact209 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact211 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic46 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact212 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic76 _ _ _ fact211 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact213 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic46 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact214 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic76 _ _ _ fact213 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact215 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic42 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact216 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic76 _ _ _ fact215 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact217 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic44 _ _ _ Shared03.fact915 Shared03.fact657 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact218 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact98 fact217 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact219 : TopologyByExample.BSpace (sp33) :=
  propLogic44 _ _ _ Shared02.fact130 fact173 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact220 : TopologyByExample.BSpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact77 fact219 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact221 : TopologyByExample.CSpace (sp33) :=
  propLogic44 _ _ _ Shared02.fact132 Shared03.fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact222 : TopologyByExample.CSpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact80 fact221 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic44 _ _ _ Shared03.fact908 Shared03.fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact224 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact91 fact223 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact225 : ¬(CompactSpace (sp18)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact226 : LocallyCompactSpace (sp33) :=
  propLogic44 _ _ _ Shared03.fact907 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact227 : LocallyCompactSpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact90 fact226 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact228 : PrespectralSpace (sp33) :=
  propLogic44 _ _ _ Shared03.fact904 fact184 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact229 : PrespectralSpace (sp18) :=
  propLogic75 _ _ _ Shared03.fact87 fact228 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact230 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic42 _ _ _ Shared03.fact647 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic76 _ _ _ fact230 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic46 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact234 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic76 _ _ _ fact233 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact235 : ¬(Finite (sp18)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact236 : ¬(Countable (sp18)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact237 : ¬(FirstCountableTopology (sp33)) :=
  propLogic42 _ _ _ Shared03.fact653 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact238 : ¬(FirstCountableTopology (sp18)) :=
  propLogic76 _ _ _ fact237 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact239 : ¬(SecondCountableTopology (sp18)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact240 : ¬(BaireSpace (sp33)) :=
  propLogic46 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact241 : ¬(BaireSpace (sp18)) :=
  propLogic76 _ _ _ fact240 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact242 : T0Space (sp33) :=
  propLogic44 _ _ _ Shared03.fact920 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact243 : T0Space (sp18) :=
  propLogic75 _ _ _ Shared03.fact101 fact242 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp33)))
private theorem fact244 : CompactSpace (sp6) :=
  propLogic44 _ _ _ Shared03.fact648 Shared01.fact482 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic46 _ _ _ Shared03.fact656 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(Finite (sp6)) :=
  propLogic42 _ _ _ Shared01.fact490 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(Countable (sp6)) :=
  propLogic42 _ _ _ Shared01.fact488 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact248 : ¬(SecondCountableTopology (sp6)) :=
  propLogic42 _ _ _ Shared01.fact496 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact249 : CompactSpace (sp33) :=
  propLogic44 _ _ _ Shared03.fact901 Shared03.fact648 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact250 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic42 _ _ _ Shared03.fact656 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact251 : ¬(Finite (sp33)) :=
  propLogic46 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact252 : ¬(Countable (sp33)) :=
  propLogic42 _ _ _ Shared03.fact650 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact253 : ¬(SecondCountableTopology (sp33)) :=
  propLogic42 _ _ _ Shared03.fact658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp59)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact255 : ¬(T1Space (sp24)) :=
  propLogic76 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact257 : ¬(T2Space (sp24)) :=
  propLogic76 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact258 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact259 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact260 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic74 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact264 : TopologyByExample.CSpace (sp24) :=
  propLogic75 _ _ _ Shared02.fact792 Shared02.fact412 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact265 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic75 _ _ _ Shared02.fact796 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact266 : ¬(CompactSpace (sp24)) :=
  propLogic74 _ _ _ Shared02.fact794 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact267 : LocallyCompactSpace (sp24) :=
  propLogic75 _ _ _ Shared02.fact795 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact268 : ¬(PrespectralSpace (sp24)) :=
  propLogic74 _ _ _ Shared02.fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact269 : TopologicalSpace.NoetherianSpace (sp47) :=
  propLogic49 _ _ _ Shared03.fact466 Shared03.fact269 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact270 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic1 _ _ fact269 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp47)))
private theorem fact271 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic75 _ _ _ Shared02.fact793 fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact272 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic74 _ _ _ Shared02.fact802 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact273 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic76 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact274 : ¬(Finite (sp24)) :=
  propLogic76 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact275 : ¬(Countable (sp24)) :=
  propLogic76 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact276 : ¬(FirstCountableTopology (sp24)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact277 : ¬(SecondCountableTopology (sp24)) :=
  propLogic76 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact278 : ¬(BaireSpace (sp24)) :=
  propLogic74 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact279 : T0Space (sp24) :=
  propLogic75 _ _ _ Shared02.fact785 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact280 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact281 : ¬(T1Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact282 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact275 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact283 : ¬(T2Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact284 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact797 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact285 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact800 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact286 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact804 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact287 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic42 _ _ _ Shared03.fact261 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact288 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic44 _ _ _ Shared02.fact803 Shared03.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact290 : TopologyByExample.CSpace (sp57) :=
  propLogic44 _ _ _ Shared02.fact792 Shared03.fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact291 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic44 _ _ _ Shared02.fact796 Shared03.fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact292 : ¬(CompactSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact794 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact293 : LocallyCompactSpace (sp57) :=
  propLogic44 _ _ _ Shared02.fact795 Shared03.fact264 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact294 : ¬(PrespectralSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact295 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic44 _ _ _ Shared02.fact793 Shared03.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact296 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact802 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact297 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact298 : ¬(Finite (sp57)) :=
  propLogic42 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact299 : ¬(Countable (sp57)) :=
  propLogic42 _ _ _ Shared03.fact273 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact300 : ¬(FirstCountableTopology (sp57)) :=
  propLogic42 _ _ _ Shared03.fact260 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact301 : ¬(SecondCountableTopology (sp57)) :=
  propLogic42 _ _ _ Shared03.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact302 : ¬(BaireSpace (sp57)) :=
  propLogic46 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact303 : T0Space (sp57) :=
  propLogic44 _ _ _ Shared02.fact785 Shared03.fact279 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact304 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic43 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition305 : Nonempty (sp24) := by
  have h620 : Nonempty TopologyByExample.RealScottSpace := condition57
  let : Nonempty TopologyByExample.RealScottSpace := h620
  have h619 : Nonempty (sp24) := inferInstance
  exact h619
private theorem fact306 : ¬(T1Space (sp8)) :=
  have _h621 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact307 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h624 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact308 : ¬(T2Space (sp8)) :=
  have _h627 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact309 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic43 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact312 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic43 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact313 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic43 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact314 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact315 : TopologyByExample.CSpace (sp8) :=
  propLogic45 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact316 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic45 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact317 : CompactSpace (sp8) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact318 : LocallyCompactSpace (sp8) :=
  propLogic45 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact319 : ¬(PrespectralSpace (sp8)) :=
  propLogic43 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact320 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic45 _ _ fact271 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact272 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact322 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h656 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact323 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact274 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact324 : ¬(Countable (sp8)) :=
  propLogic43 _ _ fact275 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact325 : ¬(FirstCountableTopology (sp8)) :=
  propLogic43 _ _ fact276 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact326 : ¬(SecondCountableTopology (sp8)) :=
  propLogic43 _ _ fact277 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact327 : ¬(BaireSpace (sp8)) :=
  propLogic43 _ _ fact278 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact328 : T0Space (sp8) :=
  propLogic45 _ _ fact279 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact329 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic43 _ _ fact280 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition330 : Nonempty (sp57) := by
  have h674 : Nonempty TopologyByExample.RealScottSpace := condition57
  let : Nonempty TopologyByExample.RealScottSpace := h674
  have h673 : Nonempty (sp57) := inferInstance
  exact h673
private theorem fact331 : ¬(T1Space (sp35)) :=
  have _h675 : Nonempty (sp57) := condition330
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact332 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h678 : Nonempty (sp57) := condition330
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact333 : ¬(T2Space (sp35)) :=
  have _h681 : Nonempty (sp57) := condition330
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact334 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic43 _ _ fact284 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact335 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic43 _ _ fact285 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact336 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic43 _ _ fact286 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact337 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic43 _ _ fact287 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact338 : TopologyByExample.ScottTopologySpace (sp35) :=
  propLogic45 _ _ fact288 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact339 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic43 _ _ fact289 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact340 : TopologyByExample.CSpace (sp35) :=
  propLogic45 _ _ fact290 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact341 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic45 _ _ fact291 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact342 : CompactSpace (sp35) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact343 : LocallyCompactSpace (sp35) :=
  propLogic45 _ _ fact293 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact344 : ¬(PrespectralSpace (sp35)) :=
  propLogic43 _ _ fact294 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact345 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic45 _ _ fact295 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic43 _ _ fact296 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h710 : Nonempty (sp57) := condition330
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact348 : ¬(Finite (sp35)) :=
  propLogic43 _ _ fact298 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact349 : ¬(Countable (sp35)) :=
  propLogic43 _ _ fact299 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact350 : ¬(FirstCountableTopology (sp35)) :=
  propLogic43 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact351 : ¬(SecondCountableTopology (sp35)) :=
  propLogic43 _ _ fact301 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact352 : ¬(BaireSpace (sp35)) :=
  propLogic43 _ _ fact302 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact353 : T0Space (sp35) :=
  propLogic45 _ _ fact303 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact354 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact691 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact355 : ¬(T1Space (sp43)) :=
  propLogic76 _ _ _ Shared00.fact694 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact356 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact682 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact357 : ¬(T2Space (sp43)) :=
  propLogic76 _ _ _ Shared00.fact696 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact358 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact677 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact359 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact697 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact690 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact361 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact363 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact364 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact365 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic75 _ _ _ Shared02.fact198 Shared00.fact674 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact366 : ¬(CompactSpace (sp43)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact367 : LocallyCompactSpace (sp43) :=
  propLogic75 _ _ _ Shared02.fact196 Shared00.fact683 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact368 : PrespectralSpace (sp43) :=
  propLogic75 _ _ _ Shared02.fact197 Shared00.fact670 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact369 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic75 _ _ _ Shared02.fact190 Shared00.fact666 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact370 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact371 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact700 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact372 : ¬(Finite (sp43)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact373 : ¬(Countable (sp43)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact374 : ¬(FirstCountableTopology (sp43)) :=
  propLogic76 _ _ _ Shared00.fact680 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact375 : ¬(SecondCountableTopology (sp43)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact376 : ¬(BaireSpace (sp43)) :=
  propLogic76 _ _ _ Shared00.fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact377 : T0Space (sp43) :=
  propLogic75 _ _ _ Shared02.fact209 Shared00.fact692 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact378 : TopologyByExample.TDSpace (sp50) :=
  propLogic75 _ _ _ Shared02.fact184 Shared01.fact625 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(T1Space (sp50)) :=
  propLogic76 _ _ _ Shared01.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact380 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact618 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(T2Space (sp50)) :=
  propLogic76 _ _ _ Shared01.fact631 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact382 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact612 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact383 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact632 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact624 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact385 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact387 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact389 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic75 _ _ _ Shared02.fact198 Shared01.fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : ¬(CompactSpace (sp50)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact391 : LocallyCompactSpace (sp50) :=
  propLogic75 _ _ _ Shared02.fact196 Shared01.fact619 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : PrespectralSpace (sp50) :=
  propLogic75 _ _ _ Shared02.fact197 Shared01.fact604 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic75 _ _ _ Shared02.fact190 Shared01.fact600 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact635 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(Finite (sp50)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(Countable (sp50)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(FirstCountableTopology (sp50)) :=
  propLogic76 _ _ _ Shared01.fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(SecondCountableTopology (sp50)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(BaireSpace (sp50)) :=
  propLogic76 _ _ _ Shared01.fact596 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : T0Space (sp50) :=
  propLogic75 _ _ _ Shared02.fact209 Shared01.fact627 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact590 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact403 : ¬(T1Space (sp49)) :=
  propLogic76 _ _ _ Shared00.fact593 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact404 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact584 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact405 : ¬(T2Space (sp49)) :=
  propLogic76 _ _ _ Shared00.fact595 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact406 : TopologyByExample.DSpace (sp49) :=
  propLogic75 _ _ _ Shared02.fact202 Shared00.fact580 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact407 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact596 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact408 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact589 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact409 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact410 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact411 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact412 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact413 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic75 _ _ _ Shared02.fact198 Shared00.fact576 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact414 : ¬(CompactSpace (sp49)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact415 : LocallyCompactSpace (sp49) :=
  propLogic75 _ _ _ Shared02.fact196 Shared00.fact585 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact416 : PrespectralSpace (sp49) :=
  propLogic75 _ _ _ Shared02.fact197 Shared00.fact573 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact417 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic75 _ _ _ Shared02.fact190 Shared00.fact569 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact418 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact419 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact599 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact420 : ¬(Finite (sp49)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact421 : ¬(Countable (sp49)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact422 : ¬(FirstCountableTopology (sp49)) :=
  propLogic76 _ _ _ Shared00.fact582 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact423 : ¬(SecondCountableTopology (sp49)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact424 : ¬(BaireSpace (sp49)) :=
  propLogic76 _ _ _ Shared00.fact566 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact425 : T0Space (sp49) :=
  propLogic75 _ _ _ Shared02.fact209 Shared00.fact591 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact426 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact427 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic76 _ _ _ fact426 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact428 : ¬(T1Space (sp25)) :=
  propLogic74 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact429 : ¬(T1Space (sp12)) :=
  propLogic76 _ _ _ fact428 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact430 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic74 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact431 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic76 _ _ _ fact430 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact432 : ¬(T2Space (sp25)) :=
  propLogic74 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact433 : ¬(T2Space (sp12)) :=
  propLogic76 _ _ _ fact432 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact434 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic74 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact435 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic76 _ _ _ fact434 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic74 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic76 _ _ _ fact436 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic74 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact439 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic76 _ _ _ fact438 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact440 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic76 _ _ _ fact440 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic76 _ _ _ fact442 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact444 : TopologyByExample.BSpace (sp47) :=
  propLogic49 _ _ _ Shared03.fact457 Shared03.fact262 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact445 : TopologyByExample.BSpace (sp25) :=
  propLogic75 _ _ _ Shared02.fact130 fact444 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact446 : TopologyByExample.BSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact77 fact445 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact447 : TopologyByExample.CSpace (sp25) :=
  propLogic75 _ _ _ Shared02.fact132 Shared02.fact412 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact448 : TopologyByExample.CSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact80 fact447 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact449 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact908 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact450 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact91 fact449 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact451 : ¬(CompactSpace (sp12)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact452 : LocallyCompactSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact907 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact453 : LocallyCompactSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact90 fact452 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact454 : PrespectralSpace (sp47) :=
  propLogic49 _ _ _ Shared03.fact471 fact183 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact455 : PrespectralSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact904 fact454 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact456 : PrespectralSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact87 fact455 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact457 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact898 fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact458 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic75 _ _ _ Shared03.fact84 fact457 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact459 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact460 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic74 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact461 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic76 _ _ _ fact460 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact462 : ¬(Finite (sp12)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact463 : ¬(Countable (sp12)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact464 : ¬(FirstCountableTopology (sp25)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact465 : ¬(FirstCountableTopology (sp12)) :=
  propLogic76 _ _ _ fact464 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact466 : ¬(SecondCountableTopology (sp12)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact467 : ¬(BaireSpace (sp25)) :=
  propLogic74 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact468 : ¬(BaireSpace (sp12)) :=
  propLogic76 _ _ _ fact467 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact469 : T0Space (sp25) :=
  propLogic75 _ _ _ Shared03.fact920 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact470 : T0Space (sp12) :=
  propLogic75 _ _ _ Shared03.fact101 fact469 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp25)))
private theorem fact471 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic54 _ _ _ Shared03.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact472 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic76 _ _ _ fact471 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact473 : ¬(T1Space (sp58)) :=
  propLogic48 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact474 : ¬(T1Space (sp37)) :=
  propLogic76 _ _ _ fact473 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact476 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic76 _ _ _ fact475 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact477 : ¬(T2Space (sp58)) :=
  propLogic48 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact478 : ¬(T2Space (sp37)) :=
  propLogic76 _ _ _ fact477 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact479 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact480 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic76 _ _ _ fact479 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact481 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact482 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic76 _ _ _ fact481 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact483 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact484 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic76 _ _ _ fact483 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact485 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic54 _ _ _ Shared03.fact261 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact486 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic76 _ _ _ fact485 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact487 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact915 Shared03.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact488 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact98 fact487 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact489 : TopologyByExample.BSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact130 Shared03.fact262 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact490 : TopologyByExample.BSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact77 fact489 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact491 : TopologyByExample.CSpace (sp58) :=
  propLogic72 _ _ _ Shared02.fact132 Shared03.fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact492 : TopologyByExample.CSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact80 fact491 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact493 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact908 Shared03.fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact494 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact91 fact493 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact495 : ¬(CompactSpace (sp37)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact496 : LocallyCompactSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact907 Shared03.fact264 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact497 : LocallyCompactSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact90 fact496 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact498 : PrespectralSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact904 fact183 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact499 : PrespectralSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact87 fact498 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact500 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact898 Shared03.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact501 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic75 _ _ _ Shared03.fact84 fact500 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact502 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact503 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic48 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic76 _ _ _ fact503 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact505 : ¬(Finite (sp37)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact506 : ¬(Countable (sp37)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact507 : ¬(FirstCountableTopology (sp58)) :=
  propLogic54 _ _ _ Shared03.fact260 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact508 : ¬(FirstCountableTopology (sp37)) :=
  propLogic76 _ _ _ fact507 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact509 : ¬(SecondCountableTopology (sp37)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact510 : ¬(BaireSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact511 : ¬(BaireSpace (sp37)) :=
  propLogic76 _ _ _ fact510 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact512 : T0Space (sp58) :=
  propLogic72 _ _ _ Shared03.fact920 Shared03.fact279 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact513 : T0Space (sp37) :=
  propLogic75 _ _ _ Shared03.fact101 fact512 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic76 _ _ _ fact426 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact515 : ¬(T1Space (sp2)) :=
  propLogic74 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic74 _ _ _ Shared01.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact517 : ¬(T2Space (sp2)) :=
  propLogic74 _ _ _ Shared01.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact518 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic76 _ _ _ fact434 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact519 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic76 _ _ _ fact436 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic76 _ _ _ fact438 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact521 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic76 _ _ _ fact440 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic76 _ _ _ fact442 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact523 : TopologyByExample.BSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact224 fact445 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact524 : TopologyByExample.CSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact232 fact447 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact244 fact449 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact526 : CompactSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact901 Shared02.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact527 : CompactSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact235 fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact528 : LocallyCompactSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact257 fact452 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact529 : PrespectralSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact239 fact455 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact530 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic75 _ _ _ Shared01.fact233 fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic74 _ _ _ Shared01.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact532 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic74 _ _ _ Shared01.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact533 : ¬(Finite (sp2)) :=
  propLogic74 _ _ _ Shared01.fact249 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact534 : ¬(Countable (sp2)) :=
  propLogic74 _ _ _ Shared01.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact535 : ¬(FirstCountableTopology (sp2)) :=
  propLogic76 _ _ _ fact464 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact536 : ¬(SecondCountableTopology (sp2)) :=
  propLogic74 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact537 : ¬(BaireSpace (sp2)) :=
  propLogic76 _ _ _ fact467 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact538 : T0Space (sp2) :=
  propLogic75 _ _ _ Shared01.fact271 fact469 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp25)))
private theorem fact539 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic76 _ _ _ fact471 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact540 : ¬(T1Space (sp17)) :=
  propLogic74 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact541 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact542 : ¬(T2Space (sp17)) :=
  propLogic74 _ _ _ Shared01.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact543 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic76 _ _ _ fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact544 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic76 _ _ _ fact481 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact545 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic76 _ _ _ fact483 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact546 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic76 _ _ _ fact485 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact547 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact261 fact487 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact548 : TopologyByExample.BSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact224 fact489 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact549 : TopologyByExample.CSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact232 fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact550 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact244 fact493 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact551 : CompactSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact901 Shared03.fact271 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact552 : CompactSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact235 fact551 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact553 : LocallyCompactSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact257 fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact554 : PrespectralSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact239 fact498 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic75 _ _ _ Shared01.fact233 fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact558 : ¬(Finite (sp17)) :=
  propLogic74 _ _ _ Shared01.fact249 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact559 : ¬(Countable (sp17)) :=
  propLogic74 _ _ _ Shared01.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact560 : ¬(FirstCountableTopology (sp17)) :=
  propLogic76 _ _ _ fact507 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact561 : ¬(SecondCountableTopology (sp17)) :=
  propLogic74 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact562 : ¬(BaireSpace (sp17)) :=
  propLogic76 _ _ _ fact510 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact563 : T0Space (sp17) :=
  propLogic75 _ _ _ Shared01.fact271 fact512 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact564 : TopologicalSpace.NoetherianSpace (sp25) :=
  propLogic75 _ _ _ Shared03.fact897 fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact565 : ¬(Finite (sp25)) :=
  propLogic74 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact566 : ¬(Countable (sp25)) :=
  propLogic76 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact567 : ¬(SecondCountableTopology (sp25)) :=
  propLogic76 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact568 : TopologicalSpace.NoetherianSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact897 Shared03.fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact569 : ¬(Finite (sp58)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact570 : ¬(Countable (sp58)) :=
  propLogic54 _ _ _ Shared03.fact273 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact571 : ¬(SecondCountableTopology (sp58)) :=
  propLogic54 _ _ _ Shared03.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact572 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1083 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact573 : ¬(T1Space (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1085 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1074 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact575 : ¬(T2Space (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1086 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact576 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1072 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact577 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1087 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact578 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1082 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact579 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact580 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact581 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact582 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact583 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic75 _ _ _ Shared02.fact198 Shared01.fact1070 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact584 : ¬(CompactSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact585 : LocallyCompactSpace (sp19) :=
  propLogic75 _ _ _ Shared02.fact196 Shared01.fact1076 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact586 : PrespectralSpace (sp19) :=
  propLogic75 _ _ _ Shared02.fact197 Shared01.fact1068 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact587 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1064 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact588 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1088 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact590 : ¬(Finite (sp19)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact591 : ¬(Countable (sp19)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact592 : FirstCountableTopology (sp19) :=
  propLogic75 _ _ _ Shared02.fact204 Shared01.fact1073 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : ¬(SecondCountableTopology (sp19)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : ¬(BaireSpace (sp19)) :=
  propLogic76 _ _ _ Shared01.fact1061 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : T0Space (sp19) :=
  propLogic75 _ _ _ Shared02.fact209 Shared01.fact1084 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : TopologyByExample.TDSpace (sp41) :=
  propLogic75 _ _ _ Shared02.fact184 Shared02.fact455 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact597 : ¬(T1Space (sp41)) :=
  propLogic76 _ _ _ Shared02.fact457 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact449 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact599 : ¬(T2Space (sp41)) :=
  propLogic76 _ _ _ Shared02.fact459 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact600 : TopologyByExample.DSpace (sp41) :=
  propLogic75 _ _ _ Shared02.fact202 Shared02.fact445 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact460 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact454 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact603 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic75 _ _ _ Shared02.fact198 Shared02.fact443 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact608 : ¬(CompactSpace (sp41)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact609 : LocallyCompactSpace (sp41) :=
  propLogic75 _ _ _ Shared02.fact196 Shared02.fact450 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact610 : PrespectralSpace (sp41) :=
  propLogic75 _ _ _ Shared02.fact197 Shared02.fact442 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact439 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact463 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact614 : ¬(Finite (sp41)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact615 : ¬(Countable (sp41)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact616 : FirstCountableTopology (sp41) :=
  propLogic75 _ _ _ Shared02.fact204 Shared02.fact447 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact617 : ¬(SecondCountableTopology (sp41)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : ¬(BaireSpace (sp41)) :=
  propLogic76 _ _ _ Shared02.fact437 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : T0Space (sp41) :=
  propLogic75 _ _ _ Shared02.fact209 Shared02.fact456 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic43 _ _ fact572 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition621 : Nonempty TopologyByExample.OmegaOne := by
  have h1260 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition622 : Nonempty (sp19) := by
  have h1261 : Nonempty TopologyByExample.OmegaOne := condition621
  let : Nonempty TopologyByExample.OmegaOne := h1261
  have h1259 : Nonempty (sp19) := inferInstance
  exact h1259
private theorem fact623 : ¬(T1Space (sp4)) :=
  have _h1262 : Nonempty (sp19) := condition622
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact624 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1265 : Nonempty (sp19) := condition622
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact625 : ¬(T2Space (sp4)) :=
  have _h1268 : Nonempty (sp19) := condition622
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact626 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic43 _ _ fact576 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact627 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic43 _ _ fact577 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact628 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic43 _ _ fact578 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact629 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic43 _ _ fact579 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact630 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic43 _ _ fact580 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact631 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic43 _ _ fact581 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact632 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic43 _ _ fact582 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact633 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic45 _ _ fact583 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact634 : CompactSpace (sp4) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact635 : LocallyCompactSpace (sp4) :=
  propLogic45 _ _ fact585 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact636 : PrespectralSpace (sp4) :=
  propLogic45 _ _ fact586 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact637 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic43 _ _ fact587 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact638 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic43 _ _ fact588 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact639 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1297 : Nonempty (sp19) := condition622
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact640 : ¬(Finite (sp4)) :=
  propLogic43 _ _ fact590 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact641 : ¬(Countable (sp4)) :=
  propLogic43 _ _ fact591 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact642 : FirstCountableTopology (sp4) :=
  propLogic45 _ _ fact592 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact643 : ¬(SecondCountableTopology (sp4)) :=
  propLogic43 _ _ fact593 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact644 : ¬(BaireSpace (sp4)) :=
  propLogic43 _ _ fact594 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact645 : T0Space (sp4) :=
  propLogic45 _ _ fact595 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact646 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact907 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(T1Space (sp39)) :=
  propLogic76 _ _ _ Shared02.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact900 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact649 : ¬(T2Space (sp39)) :=
  propLogic76 _ _ _ Shared02.fact912 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact650 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact894 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact913 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact906 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact653 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact654 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact655 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact656 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact657 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic75 _ _ _ Shared02.fact198 Shared02.fact891 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact658 : ¬(CompactSpace (sp39)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact659 : LocallyCompactSpace (sp39) :=
  propLogic75 _ _ _ Shared02.fact196 Shared02.fact901 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact660 : PrespectralSpace (sp39) :=
  propLogic75 _ _ _ Shared02.fact197 Shared02.fact888 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact661 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic75 _ _ _ Shared02.fact190 Shared02.fact884 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact662 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact916 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact664 : ¬(Finite (sp39)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact665 : ¬(Countable (sp39)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact666 : FirstCountableTopology (sp39) :=
  propLogic75 _ _ _ Shared02.fact204 Shared02.fact897 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact667 : ¬(SecondCountableTopology (sp39)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact668 : ¬(BaireSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact879 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact669 : T0Space (sp39) :=
  propLogic75 _ _ _ Shared02.fact209 Shared02.fact908 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact670 : TopologyByExample.TDSpace (sp65) :=
  propLogic44 _ _ _ Shared02.fact184 Shared02.fact149 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(T1Space (sp65)) :=
  propLogic42 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic42 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(T2Space (sp65)) :=
  propLogic42 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.DSpace (sp65)) :=
  propLogic42 _ _ _ Shared03.fact910 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic42 _ _ _ Shared03.fact921 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic42 _ _ _ Shared03.fact922 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic46 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic46 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic46 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic44 _ _ _ Shared02.fact198 Shared03.fact908 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(CompactSpace (sp65)) :=
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : LocallyCompactSpace (sp65) :=
  propLogic44 _ _ _ Shared02.fact196 Shared03.fact907 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : PrespectralSpace (sp65) :=
  propLogic44 _ _ _ Shared02.fact197 Shared03.fact904 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic44 _ _ _ Shared02.fact190 Shared03.fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic46 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic42 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : ¬(Finite (sp65)) :=
  propLogic42 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact689 : ¬(Countable (sp65)) :=
  propLogic46 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : FirstCountableTopology (sp65) :=
  propLogic44 _ _ _ Shared02.fact204 Shared03.fact912 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact691 : ¬(SecondCountableTopology (sp65)) :=
  propLogic46 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact692 : ¬(BaireSpace (sp65)) :=
  propLogic42 _ _ _ Shared03.fact894 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact693 : T0Space (sp65) :=
  propLogic44 _ _ _ Shared02.fact209 Shared03.fact920 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact557 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(T1Space (sp48)) :=
  propLogic76 _ _ _ Shared01.fact559 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact552 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(T2Space (sp48)) :=
  propLogic76 _ _ _ Shared01.fact560 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : TopologyByExample.DSpace (sp48) :=
  propLogic75 _ _ _ Shared02.fact202 Shared01.fact549 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact561 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact556 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic75 _ _ _ Shared02.fact198 Shared01.fact547 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(CompactSpace (sp48)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : LocallyCompactSpace (sp48) :=
  propLogic75 _ _ _ Shared02.fact196 Shared01.fact553 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : PrespectralSpace (sp48) :=
  propLogic75 _ _ _ Shared02.fact197 Shared01.fact546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic75 _ _ _ Shared02.fact190 Shared01.fact544 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact710 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact562 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact712 : ¬(Finite (sp48)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact713 : ¬(Countable (sp48)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact714 : FirstCountableTopology (sp48) :=
  propLogic75 _ _ _ Shared02.fact204 Shared01.fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact715 : ¬(SecondCountableTopology (sp48)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact716 : ¬(BaireSpace (sp48)) :=
  propLogic76 _ _ _ Shared01.fact541 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact717 : T0Space (sp48) :=
  propLogic75 _ _ _ Shared02.fact209 Shared01.fact558 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact718 : TopologyByExample.TDSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact184 Shared02.fact254 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact719 : ¬(T1Space (sp53)) :=
  propLogic54 _ _ _ Shared02.fact257 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic54 _ _ _ Shared02.fact247 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(T2Space (sp53)) :=
  propLogic54 _ _ _ Shared02.fact258 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : TopologyByExample.DSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact202 Shared02.fact239 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic54 _ _ _ Shared02.fact259 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic54 _ _ _ Shared02.fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic48 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact729 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact198 Shared02.fact237 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact730 : ¬(CompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact731 : LocallyCompactSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact196 Shared02.fact248 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact732 : PrespectralSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact197 Shared02.fact234 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact733 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic72 _ _ _ Shared02.fact190 Shared02.fact232 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact734 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic48 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact735 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic54 _ _ _ Shared02.fact260 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact736 : ¬(Finite (sp53)) :=
  propLogic48 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact737 : ¬(Countable (sp53)) :=
  propLogic48 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact738 : FirstCountableTopology (sp53) :=
  propLogic72 _ _ _ Shared02.fact204 Shared02.fact246 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact739 : ¬(SecondCountableTopology (sp53)) :=
  propLogic48 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact740 : ¬(BaireSpace (sp53)) :=
  propLogic54 _ _ _ Shared02.fact228 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact741 : T0Space (sp53) :=
  propLogic72 _ _ _ Shared02.fact209 Shared02.fact256 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact742 : T1Space (sp68) :=
  propLogic44 _ _ _ Shared02.fact179 Shared03.fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic42 _ _ _ Shared02.fact448 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(T2Space (sp68)) :=
  propLogic42 _ _ _ Shared02.fact458 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic42 _ _ _ Shared02.fact462 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(BaireSpace (sp68)) :=
  propLogic42 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic43 _ _ fact646 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty (sp39) := by
  have h1517 : Nonempty TopologyByExample.OmegaOne := condition621
  let : Nonempty TopologyByExample.OmegaOne := h1517
  have h1516 : Nonempty (sp39) := inferInstance
  exact h1516
private theorem fact749 : ¬(T1Space (sp21)) :=
  have _h1518 : Nonempty (sp39) := condition748
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1521 : Nonempty (sp39) := condition748
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact751 : ¬(T2Space (sp21)) :=
  have _h1524 : Nonempty (sp39) := condition748
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact752 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic43 _ _ fact650 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact753 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact651 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact754 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact652 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact755 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact653 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic43 _ _ fact654 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact655 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact656 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact759 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic45 _ _ fact657 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact760 : CompactSpace (sp21) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact761 : LocallyCompactSpace (sp21) :=
  propLogic45 _ _ fact659 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact762 : PrespectralSpace (sp21) :=
  propLogic45 _ _ fact660 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact763 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic45 _ _ fact661 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact662 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact765 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1553 : Nonempty (sp39) := condition748
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact766 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact664 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact767 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact665 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact768 : FirstCountableTopology (sp21) :=
  propLogic45 _ _ fact666 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact769 : ¬(SecondCountableTopology (sp21)) :=
  propLogic43 _ _ fact667 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact770 : ¬(BaireSpace (sp21)) :=
  propLogic43 _ _ fact668 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact771 : T0Space (sp21) :=
  propLogic45 _ _ fact669 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact772 : TopologyByExample.TDSpace (sp45) :=
  propLogic45 _ _ fact670 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition773 : Nonempty (sp65) := by
  have h1571 : Nonempty TopologyByExample.OmegaOne := condition621
  let : Nonempty TopologyByExample.OmegaOne := h1571
  have h1570 : Nonempty (sp65) := inferInstance
  exact h1570
private theorem fact774 : ¬(T1Space (sp45)) :=
  have _h1572 : Nonempty (sp65) := condition773
  propLogic47 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1575 : Nonempty (sp65) := condition773
  propLogic47 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact776 : ¬(T2Space (sp45)) :=
  have _h1578 : Nonempty (sp65) := condition773
  propLogic47 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact777 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic43 _ _ fact674 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic43 _ _ fact675 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic43 _ _ fact676 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic43 _ _ fact677 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic43 _ _ fact678 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic43 _ _ fact679 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic43 _ _ fact680 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact784 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic45 _ _ fact681 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact785 : CompactSpace (sp45) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact786 : LocallyCompactSpace (sp45) :=
  propLogic45 _ _ fact683 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact787 : PrespectralSpace (sp45) :=
  propLogic45 _ _ fact684 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic45 _ _ fact685 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic43 _ _ fact686 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1607 : Nonempty (sp65) := condition773
  propLogic47 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact791 : ¬(Finite (sp45)) :=
  propLogic43 _ _ fact688 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact792 : ¬(Countable (sp45)) :=
  propLogic43 _ _ fact689 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact793 : FirstCountableTopology (sp45) :=
  propLogic45 _ _ fact690 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact794 : ¬(SecondCountableTopology (sp45)) :=
  propLogic43 _ _ fact691 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact795 : ¬(BaireSpace (sp45)) :=
  propLogic43 _ _ fact692 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact796 : T0Space (sp45) :=
  propLogic45 _ _ fact693 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact797 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic31 _ _ Shared02.fact179 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact798 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact799 : TopologyByExample.TDSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact176 fact798 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact800 : T1Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact175 fact797 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition801 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1631 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1631
  have h1632 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1631
    exact (inferInstance))
  let : Nonempty Bool := h1632
  have h1630 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1631
    let h_nonempty := h1632
    exact (inferInstance))
  exact h1630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition802 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h1634 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h1634
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1633 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1635 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic100 _ _ _ Shared03.fact191 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact804 : ¬(T2Space (sp56)) :=
  have _h1638 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1639 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact195 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact805 : TopologyByExample.DSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact797 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact806 : TopologyByExample.DSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact188 fact805 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact807 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ _ _ _ _ _ _ _ Shared02.fact178 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact808 : TopologyByExample.SoberSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact193 fact807 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact809 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic2 _ _ fact808 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact810 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h1652 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1653 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact172 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact811 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h1656 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1657 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic66 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact812 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h1660 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1661 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact171 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact813 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h1664 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1665 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact177 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact814 : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic101 _ _ _ _ Shared02.fact178 Shared02.fact193 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact815 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic28 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact816 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact815 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact817 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic49 _ _ _ fact814 fact816 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact818 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact817 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact819 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact185 fact818 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact820 : ¬(CompactSpace (sp56)) :=
  have _h1680 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1681 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact181 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact821 : LocallyCompactSpace (sp56) :=
  propLogic64 _ _ _ Shared03.fact184 fact817 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact822 : ¬(PrespectralSpace (sp56)) :=
  have _h1686 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1687 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact170 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h1690 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1691 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic63 _ _ _ _ _ Shared03.fact178 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h1694 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1695 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact189 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1698 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1699 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact196 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact826 : ¬(Finite (sp56)) :=
  have _h1702 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1703 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact190 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact827 : ¬(Countable (sp56)) :=
  have _h1706 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1707 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact187 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact828 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem fact829 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic1 _ _ fact828 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem fact830 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact829 Shared02.fact191 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact831 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic116 _ _ _ Shared02.fact179 fact830 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact832 : ¬(FirstCountableTopology (sp56)) :=
  have _h1716 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  propLogic32 _ _ fact831 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact833 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ Shared02.fact207 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact834 : ¬(SecondCountableTopology (sp56)) :=
  have _h1721 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  propLogic32 _ _ fact833 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact835 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ Shared02.fact178 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact836 : BaireSpace (sp56) :=
  have _h1726 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition801
  have _h1727 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic68 _ _ _ _ _ _ _ Shared03.fact174 fact817 fact835 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact837 : T0Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic31 _ _ Shared02.fact209 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact838 : T0Space (sp56) :=
  propLogic64 _ _ _ Shared03.fact194 fact837 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact839 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic43 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact840 : ¬(T1Space (sp0)) :=
  have _h1736 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact841 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h1739 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact842 : ¬(T2Space (sp0)) :=
  have _h1742 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact843 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic43 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact844 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic43 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact845 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic43 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact846 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic81 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact847 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact9 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic43 _ _ fact10 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact849 : TopologyByExample.CSpace (sp0) :=
  propLogic45 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact850 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic45 _ _ fact14 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact851 : ¬(CompactSpace (sp0)) :=
  propLogic43 _ _ fact15 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact852 : LocallyCompactSpace (sp0) :=
  propLogic45 _ _ fact17 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact853 : ¬(PrespectralSpace (sp0)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact854 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic43 _ _ fact20 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact855 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic43 _ _ fact21 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact856 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h1771 : Nonempty (sp5) := condition58
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact857 : ¬(Finite (sp0)) :=
  propLogic43 _ _ fact23 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact858 : ¬(Countable (sp0)) :=
  propLogic43 _ _ fact24 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact859 : ¬(FirstCountableTopology (sp0)) :=
  propLogic43 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact860 : ¬(SecondCountableTopology (sp0)) :=
  propLogic43 _ _ fact28 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact861 : BaireSpace (sp0) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact862 : T0Space (sp0) :=
  propLogic45 _ _ fact31 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact863 : TopologyByExample.TDSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact674 fact798 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact864 : T1Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact673 fact797 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition865 : Nonempty TopologyByExample.Telophase := by
  have h1790 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1790
private theorem fact866 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1791 : Nonempty TopologyByExample.Telophase := condition865
  have _h1792 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic100 _ _ _ Shared01.fact1141 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact867 : ¬(T2Space (sp62)) :=
  have _h1795 : Nonempty TopologyByExample.Telophase := condition865
  have _h1796 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared01.fact1146 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact868 : TopologyByExample.DSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact686 fact805 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact869 : TopologyByExample.SoberSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact696 fact807 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact870 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact871 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact831 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact872 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1807 : Nonempty TopologyByExample.Telophase := condition865
  have _h1808 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact871 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact873 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact798 fact871 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact874 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1813 : Nonempty TopologyByExample.Telophase := condition865
  have _h1814 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic67 _ _ _ _ _ fact873 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact875 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact798 fact871 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact876 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact877 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1821 : Nonempty TopologyByExample.Telophase := condition865
  have _h1822 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact876 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact878 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1825 : Nonempty TopologyByExample.Telophase := condition865
  have _h1826 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact875 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact684 fact818 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact880 : CompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact680 fact815 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact881 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact683 fact817 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact882 : ¬(PrespectralSpace (sp62)) :=
  have _h1835 : Nonempty TopologyByExample.Telophase := condition865
  have _h1836 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared03.fact668 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact883 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1839 : Nonempty TopologyByExample.Telophase := condition865
  have _h1840 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic63 _ _ _ _ _ Shared03.fact678 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact884 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ Shared02.fact205 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OmegaOne)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1845 : Nonempty TopologyByExample.Telophase := condition865
  have _h1846 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact884 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1849 : Nonempty TopologyByExample.Telophase := condition865
  have _h1850 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared01.fact1148 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact887 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic39 _ _ Shared02.fact203 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact888 : ¬(Finite (sp62)) :=
  have _h1855 : Nonempty TopologyByExample.Telophase := condition865
  have _h1856 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact887 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact889 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic39 _ _ Shared02.fact201 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact890 : ¬(Countable (sp62)) :=
  have _h1861 : Nonempty TopologyByExample.Telophase := condition865
  have _h1862 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact889 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact891 : ¬(FirstCountableTopology (sp62)) :=
  have _h1865 : Nonempty TopologyByExample.Telophase := condition865
  propLogic32 _ _ fact831 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact892 : ¬(SecondCountableTopology (sp62)) :=
  have _h1868 : Nonempty TopologyByExample.Telophase := condition865
  propLogic32 _ _ fact833 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact893 : BaireSpace (sp62) :=
  have _h1871 : Nonempty TopologyByExample.Telophase := condition865
  have _h1872 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic68 _ _ _ _ _ _ _ Shared03.fact671 fact817 fact835 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact894 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact699 fact837 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact895 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact546 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact896 : ¬(T1Space (sp9)) :=
  propLogic42 _ _ _ Shared00.fact549 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact897 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact540 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact898 : ¬(T2Space (sp9)) :=
  propLogic42 _ _ _ Shared00.fact551 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact899 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact534 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact900 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact552 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact901 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact544 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact902 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic42 _ _ _ Shared00.fact514 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact542 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact517 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact524 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact906 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic44 _ _ _ Shared01.fact655 Shared00.fact531 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact907 : ¬(CompactSpace (sp9)) :=
  propLogic46 _ _ _ Shared01.fact643 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact908 : LocallyCompactSpace (sp9) :=
  propLogic44 _ _ _ Shared01.fact658 Shared00.fact541 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact909 : PrespectralSpace (sp9) :=
  propLogic44 _ _ _ Shared01.fact653 Shared00.fact529 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic46 _ _ _ Shared01.fact641 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic46 _ _ _ Shared01.fact659 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic42 _ _ _ Shared00.fact559 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact913 : ¬(Finite (sp9)) :=
  propLogic42 _ _ _ Shared00.fact537 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact914 : ¬(Countable (sp9)) :=
  propLogic42 _ _ _ Shared00.fact533 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact915 : ¬(FirstCountableTopology (sp9)) :=
  propLogic42 _ _ _ Shared00.fact538 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact916 : ¬(SecondCountableTopology (sp9)) :=
  propLogic42 _ _ _ Shared00.fact543 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact917 : BaireSpace (sp9) :=
  propLogic44 _ _ _ Shared01.fact640 Shared00.fact523 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact918 : T0Space (sp9) :=
  propLogic44 _ _ _ Shared01.fact661 Shared00.fact548 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact919 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact537 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact920 : ¬(T1Space (sp23)) :=
  propLogic48 _ _ _ Shared02.fact540 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact530 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact922 : ¬(T2Space (sp23)) :=
  propLogic48 _ _ _ Shared02.fact541 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact923 : TopologyByExample.DSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact525 Shared01.fact657 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact542 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact535 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact926 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic48 _ _ _ Shared02.fact504 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact533 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact507 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact514 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact930 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact521 Shared01.fact655 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact931 : ¬(CompactSpace (sp23)) :=
  propLogic54 _ _ _ Shared01.fact643 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact932 : LocallyCompactSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact531 Shared01.fact658 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact933 : PrespectralSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact519 Shared01.fact653 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic54 _ _ _ Shared01.fact641 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic54 _ _ _ Shared01.fact659 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic48 _ _ _ Shared02.fact543 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact937 : ¬(Finite (sp23)) :=
  propLogic48 _ _ _ Shared02.fact528 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact938 : ¬(Countable (sp23)) :=
  propLogic48 _ _ _ Shared02.fact522 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact939 : ¬(FirstCountableTopology (sp23)) :=
  propLogic48 _ _ _ Shared02.fact529 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact940 : ¬(SecondCountableTopology (sp23)) :=
  propLogic48 _ _ _ Shared02.fact534 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact941 : BaireSpace (sp23) :=
  propLogic72 _ _ _ Shared02.fact513 Shared01.fact640 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact942 : T0Space (sp23) :=
  propLogic72 _ _ _ Shared02.fact538 Shared01.fact661 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact943 : TopologyByExample.TDSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact184 Shared02.fact492 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact944 : ¬(T1Space (sp42)) :=
  propLogic76 _ _ _ Shared02.fact495 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic76 _ _ _ Shared02.fact487 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact946 : ¬(T2Space (sp42)) :=
  propLogic76 _ _ _ Shared02.fact497 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact947 : TopologyByExample.DSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact202 Shared02.fact482 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic76 _ _ _ Shared02.fact498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact949 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic76 _ _ _ Shared02.fact490 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact950 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact954 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact198 Shared02.fact475 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact955 : ¬(CompactSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact956 : LocallyCompactSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact196 Shared02.fact488 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact957 : PrespectralSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact197 Shared02.fact472 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic76 _ _ _ Shared02.fact467 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic76 _ _ _ Shared02.fact501 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact961 : ¬(Finite (sp42)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact962 : ¬(Countable (sp42)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact963 : ¬(FirstCountableTopology (sp42)) :=
  propLogic76 _ _ _ Shared02.fact484 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact964 : ¬(SecondCountableTopology (sp42)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact965 : BaireSpace (sp42) :=
  propLogic75 _ _ _ Shared02.fact188 Shared02.fact466 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact966 : T0Space (sp42) :=
  propLogic75 _ _ _ Shared02.fact209 Shared02.fact494 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact967 : TopologyByExample.TDSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact184 Shared03.fact589 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : T1Space (sp46) :=
  propLogic75 _ _ _ Shared02.fact179 Shared03.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic76 _ _ _ Shared03.fact583 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(T2Space (sp46)) :=
  propLogic76 _ _ _ Shared03.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : TopologyByExample.DSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact202 Shared03.fact580 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic76 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic76 _ _ _ Shared03.fact588 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact198 Shared03.fact578 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(CompactSpace (sp46)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : LocallyCompactSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact196 Shared03.fact584 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : PrespectralSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact197 Shared03.fact577 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic76 _ _ _ Shared03.fact574 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic76 _ _ _ Shared03.fact594 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : ¬(Finite (sp46)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : ¬(Countable (sp46)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : ¬(FirstCountableTopology (sp46)) :=
  propLogic76 _ _ _ Shared03.fact582 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact988 : ¬(SecondCountableTopology (sp46)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : BaireSpace (sp46) :=
  propLogic75 _ _ _ Shared02.fact188 Shared03.fact572 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : T0Space (sp46) :=
  propLogic75 _ _ _ Shared02.fact209 Shared03.fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic42 _ _ _ Shared01.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact992 : ¬(T1Space (sp44)) :=
  propLogic42 _ _ _ Shared01.fact768 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic42 _ _ _ Shared01.fact762 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact994 : ¬(T2Space (sp44)) :=
  propLogic42 _ _ _ Shared01.fact769 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact995 : TopologyByExample.DSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact202 Shared01.fact759 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact996 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact210 Shared01.fact770 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact997 : TopologyByExample.SoberSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact208 Shared01.fact764 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1002 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact198 Shared01.fact756 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1003 : ¬(CompactSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1004 : LocallyCompactSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact196 Shared01.fact763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1005 : PrespectralSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact197 Shared01.fact754 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic42 _ _ _ Shared01.fact753 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic46 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic42 _ _ _ Shared01.fact771 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1009 : ¬(Finite (sp44)) :=
  propLogic46 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1010 : ¬(Countable (sp44)) :=
  propLogic46 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1011 : ¬(FirstCountableTopology (sp44)) :=
  propLogic42 _ _ _ Shared01.fact761 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1012 : ¬(SecondCountableTopology (sp44)) :=
  propLogic46 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1013 : BaireSpace (sp44) :=
  propLogic44 _ _ _ Shared02.fact188 Shared01.fact752 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1014 : T0Space (sp44) :=
  propLogic44 _ _ _ Shared02.fact209 Shared01.fact767 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1016 : ¬(T1Space (sp11)) :=
  propLogic42 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1018 : ¬(T2Space (sp11)) :=
  propLogic42 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1019 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1020 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1021 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic42 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1024 : TopologyByExample.BSpace (sp11) :=
  propLogic44 _ _ _ Shared02.fact577 fact444 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1025 : TopologyByExample.CSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact857 Shared02.fact412 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact844 Shared02.fact417 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1027 : ¬(CompactSpace (sp11)) :=
  propLogic46 _ _ _ Shared03.fact840 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1028 : LocallyCompactSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact853 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1029 : PrespectralSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact842 fact454 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic46 _ _ _ Shared03.fact838 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic46 _ _ _ Shared03.fact855 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic42 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1033 : ¬(Finite (sp11)) :=
  propLogic42 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1034 : ¬(Countable (sp11)) :=
  propLogic42 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1035 : ¬(FirstCountableTopology (sp11)) :=
  propLogic42 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1036 : ¬(SecondCountableTopology (sp11)) :=
  propLogic42 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1037 : BaireSpace (sp11) :=
  propLogic44 _ _ _ Shared03.fact836 Shared02.fact411 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1038 : T0Space (sp11) :=
  propLogic44 _ _ _ Shared03.fact864 Shared02.fact430 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact1039 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact886 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1040 : ¬(T1Space (sp14)) :=
  propLogic76 _ _ _ Shared03.fact888 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact880 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1042 : ¬(T2Space (sp14)) :=
  propLogic76 _ _ _ Shared03.fact889 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1043 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact877 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1044 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1045 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact885 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic76 _ _ _ Shared03.fact870 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1047 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact98 Shared03.fact883 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1048 : TopologyByExample.BSpace (sp30) :=
  propLogic44 _ _ _ Shared03.fact236 fact173 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1049 : TopologyByExample.BSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact77 fact1048 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1050 : TopologyByExample.CSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact80 Shared03.fact872 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact91 Shared03.fact875 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1052 : ¬(CompactSpace (sp14)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1053 : LocallyCompactSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact90 Shared03.fact881 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1054 : PrespectralSpace (sp30) :=
  propLogic44 _ _ _ Shared03.fact242 fact184 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp59)))
private theorem fact1055 : PrespectralSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact87 fact1054 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact873 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic76 _ _ _ Shared03.fact891 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1059 : ¬(Finite (sp14)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1060 : ¬(Countable (sp14)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1061 : ¬(FirstCountableTopology (sp14)) :=
  propLogic76 _ _ _ Shared03.fact879 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1062 : ¬(SecondCountableTopology (sp14)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1063 : BaireSpace (sp14) :=
  propLogic75 _ _ _ Shared03.fact79 Shared03.fact871 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1064 : T0Space (sp14) :=
  propLogic75 _ _ _ Shared03.fact101 Shared03.fact887 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact1065 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic76 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1066 : ¬(T1Space (sp38)) :=
  propLogic76 _ _ _ Shared03.fact662 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic76 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1068 : ¬(T2Space (sp38)) :=
  propLogic76 _ _ _ Shared03.fact663 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1069 : TopologyByExample.DSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact94 Shared03.fact651 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1070 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact103 Shared03.fact664 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1071 : TopologyByExample.SoberSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact100 Shared03.fact659 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic76 _ _ _ Shared03.fact644 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1073 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact98 Shared03.fact657 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1074 : TopologyByExample.BSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact77 fact173 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1075 : TopologyByExample.CSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact80 Shared03.fact646 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1076 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact91 Shared03.fact649 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1077 : ¬(CompactSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1078 : LocallyCompactSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact90 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1079 : PrespectralSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact87 fact184 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1080 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic76 _ _ _ Shared03.fact647 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic76 _ _ _ Shared03.fact665 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1083 : ¬(Finite (sp38)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1084 : ¬(Countable (sp38)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1085 : ¬(FirstCountableTopology (sp38)) :=
  propLogic76 _ _ _ Shared03.fact653 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1086 : ¬(SecondCountableTopology (sp38)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1087 : BaireSpace (sp38) :=
  propLogic75 _ _ _ Shared03.fact79 Shared03.fact645 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1088 : T0Space (sp38) :=
  propLogic75 _ _ _ Shared03.fact101 Shared03.fact661 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp59)))
private theorem fact1089 : TopologyByExample.TDSpace (sp61) :=
  propLogic64 _ _ _ Shared01.fact463 fact798 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1090 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2267 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2267
private theorem fact1091 : ¬(T1Space (sp61)) :=
  have _h2268 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2269 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared02.fact634 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1092 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h2272 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2273 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic100 _ _ _ Shared02.fact615 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1093 : ¬(T2Space (sp61)) :=
  have _h2276 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2277 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared02.fact636 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1094 : TopologyByExample.DSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact616 fact805 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1095 : TopologyByExample.SoberSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact630 fact807 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1096 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact1097 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h2286 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2287 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact871 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1098 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h2290 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2291 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic67 _ _ _ _ _ fact873 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1099 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h2294 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2295 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact876 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1100 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h2298 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2299 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact875 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1101 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact612 fact818 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1102 : CompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact607 fact815 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1103 : LocallyCompactSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact611 fact817 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1104 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic102 _ _ _ Shared02.fact194 Shared02.fact193 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1105 : PrespectralSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic64 _ _ _ fact1104 fact817 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1106 : PrespectralSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact609 fact1105 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1107 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h2314 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2315 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic63 _ _ _ _ _ Shared03.fact605 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1108 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h2318 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2319 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact884 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1109 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2322 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2323 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic46 _ _ _ Shared02.fact641 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1110 : ¬(Finite (sp61)) :=
  have _h2326 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2327 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact887 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1111 : ¬(Countable (sp61)) :=
  have _h2330 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2331 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic42 _ _ _ fact889 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1112 : ¬(FirstCountableTopology (sp61)) :=
  have _h2334 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  propLogic32 _ _ fact831 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1113 : ¬(SecondCountableTopology (sp61)) :=
  have _h2337 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  propLogic32 _ _ fact833 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1114 : BaireSpace (sp61) :=
  have _h2340 : Nonempty TopologyByExample.PosetTwoZeros := condition1090
  have _h2341 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition802
  propLogic68 _ _ _ _ _ _ _ Shared03.fact601 fact817 fact835 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1115 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact633 fact837 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1116 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1117 : ¬(T1Space (sp26)) :=
  propLogic74 _ _ _ Shared02.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact615 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1119 : ¬(T2Space (sp26)) :=
  propLogic74 _ _ _ Shared02.fact636 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1120 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic76 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1124 : TopologyByExample.BSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact598 fact444 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1125 : CompactSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact607 Shared02.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1126 : PrespectralSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact609 fact454 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1127 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic74 _ _ _ Shared03.fact625 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1128 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1129 : ¬(Finite (sp26)) :=
  propLogic74 _ _ _ Shared01.fact451 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1130 : ¬(Countable (sp26)) :=
  propLogic76 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1131 : BaireSpace (sp26) :=
  propLogic75 _ _ _ Shared03.fact601 Shared02.fact411 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1132 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic43 _ _ fact254 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1133 : ¬(T1Space (sp7)) :=
  have _h2380 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1134 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2383 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1135 : ¬(T2Space (sp7)) :=
  have _h2386 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1136 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic43 _ _ fact258 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1137 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic43 _ _ fact259 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1138 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic43 _ _ fact260 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1139 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic81 _ _ fact261 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1140 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic97 _ _ _ fact262 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1141 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic43 _ _ fact263 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1142 : TopologyByExample.CSpace (sp7) :=
  propLogic45 _ _ fact264 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1143 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic45 _ _ fact265 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1144 : ¬(CompactSpace (sp7)) :=
  propLogic43 _ _ fact266 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1145 : LocallyCompactSpace (sp7) :=
  propLogic45 _ _ fact267 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1146 : ¬(PrespectralSpace (sp7)) :=
  propLogic43 _ _ fact268 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1147 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic45 _ _ fact271 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic43 _ _ fact272 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1149 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2415 : Nonempty (sp24) := condition305
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1150 : ¬(Finite (sp7)) :=
  propLogic43 _ _ fact274 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1151 : ¬(Countable (sp7)) :=
  propLogic43 _ _ fact275 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1152 : ¬(FirstCountableTopology (sp7)) :=
  propLogic43 _ _ fact276 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1153 : ¬(SecondCountableTopology (sp7)) :=
  propLogic43 _ _ fact277 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1154 : BaireSpace (sp7) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1155 : T0Space (sp7) :=
  propLogic45 _ _ fact279 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1156 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1157 : ¬(T1Space (sp20)) :=
  propLogic76 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1159 : ¬(T2Space (sp20)) :=
  propLogic76 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1160 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact950 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1166 : TopologyByExample.CSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact952 Shared02.fact412 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact963 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1168 : CompactSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact995 Shared02.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1169 : LocallyCompactSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact953 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1170 : ¬(PrespectralSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1171 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact960 fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic74 _ _ _ Shared03.fact1001 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic76 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1174 : ¬(Finite (sp20)) :=
  propLogic76 _ _ _ Shared02.fact420 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1175 : ¬(Countable (sp20)) :=
  propLogic76 _ _ _ Shared02.fact418 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1176 : ¬(FirstCountableTopology (sp20)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1177 : ¬(SecondCountableTopology (sp20)) :=
  propLogic76 _ _ _ Shared02.fact425 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1178 : BaireSpace (sp20) :=
  propLogic75 _ _ _ Shared03.fact957 Shared02.fact411 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1179 : T0Space (sp20) :=
  propLogic75 _ _ _ Shared03.fact973 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp47)))
private theorem fact1180 : CompactSpace (sp52) :=
  propLogic44 _ _ _ Shared03.fact995 Shared03.fact271 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic46 _ _ _ Shared03.fact1001 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1182 : ¬(Finite (sp52)) :=
  propLogic42 _ _ _ Shared03.fact274 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1183 : ¬(Countable (sp52)) :=
  propLogic42 _ _ _ Shared03.fact273 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1184 : ¬(SecondCountableTopology (sp52)) :=
  propLogic42 _ _ _ Shared03.fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact546 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1186 : ¬(T1Space (sp31)) :=
  propLogic76 _ _ _ Shared00.fact549 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact540 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1188 : ¬(T2Space (sp31)) :=
  propLogic76 _ _ _ Shared00.fact551 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1189 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact534 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1190 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact552 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1191 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact544 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1195 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1196 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic75 _ _ _ Shared02.fact198 Shared00.fact531 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1197 : ¬(CompactSpace (sp31)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1198 : LocallyCompactSpace (sp31) :=
  propLogic75 _ _ _ Shared02.fact196 Shared00.fact541 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1199 : PrespectralSpace (sp31) :=
  propLogic75 _ _ _ Shared02.fact197 Shared00.fact529 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1200 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic75 _ _ _ Shared02.fact190 Shared00.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic76 _ _ _ Shared00.fact559 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1203 : ¬(Finite (sp31)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1204 : ¬(Countable (sp31)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1205 : ¬(FirstCountableTopology (sp31)) :=
  propLogic76 _ _ _ Shared00.fact538 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1206 : ¬(SecondCountableTopology (sp31)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1207 : BaireSpace (sp31) :=
  propLogic75 _ _ _ Shared02.fact188 Shared00.fact523 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1208 : T0Space (sp31) :=
  propLogic75 _ _ _ Shared02.fact209 Shared00.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1209 : TopologyByExample.TDSpace (sp28) :=
  propLogic45 _ _ fact378 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1210 : Nonempty (sp50) := by
  have h2539 : Nonempty TopologyByExample.OmegaOne := condition621
  let : Nonempty TopologyByExample.OmegaOne := h2539
  have h2538 : Nonempty (sp50) := inferInstance
  exact h2538
private theorem fact1211 : ¬(T1Space (sp28)) :=
  have _h2540 : Nonempty (sp50) := condition1210
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1212 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2543 : Nonempty (sp50) := condition1210
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1213 : ¬(T2Space (sp28)) :=
  have _h2546 : Nonempty (sp50) := condition1210
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1214 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic43 _ _ fact382 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1215 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic43 _ _ fact383 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1216 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic43 _ _ fact384 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1217 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic81 _ _ fact385 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1218 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ fact386 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1219 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic43 _ _ fact387 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic43 _ _ fact388 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1221 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic45 _ _ fact389 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1222 : ¬(CompactSpace (sp28)) :=
  propLogic43 _ _ fact390 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1223 : LocallyCompactSpace (sp28) :=
  propLogic45 _ _ fact391 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1224 : PrespectralSpace (sp28) :=
  propLogic45 _ _ fact392 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1225 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic45 _ _ fact393 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic43 _ _ fact394 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2575 : Nonempty (sp50) := condition1210
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1228 : ¬(Finite (sp28)) :=
  propLogic43 _ _ fact396 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1229 : ¬(Countable (sp28)) :=
  propLogic43 _ _ fact397 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1230 : ¬(FirstCountableTopology (sp28)) :=
  propLogic43 _ _ fact398 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1231 : ¬(SecondCountableTopology (sp28)) :=
  propLogic43 _ _ fact399 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1232 : BaireSpace (sp28) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1233 : T0Space (sp28) :=
  propLogic45 _ _ fact401 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1234 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic76 _ _ _ Shared02.fact537 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1235 : ¬(T1Space (sp51)) :=
  propLogic76 _ _ _ Shared02.fact540 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1236 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic76 _ _ _ Shared02.fact530 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1237 : ¬(T2Space (sp51)) :=
  propLogic76 _ _ _ Shared02.fact541 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1238 : TopologyByExample.DSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact202 Shared02.fact525 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1239 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic76 _ _ _ Shared02.fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1240 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic76 _ _ _ Shared02.fact535 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1241 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic74 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1242 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic74 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1243 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic74 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1244 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic74 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1245 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact198 Shared02.fact521 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1246 : ¬(CompactSpace (sp51)) :=
  propLogic74 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1247 : LocallyCompactSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact196 Shared02.fact531 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1248 : PrespectralSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact197 Shared02.fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1249 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact190 Shared02.fact516 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1250 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic74 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic76 _ _ _ Shared02.fact543 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1252 : ¬(Finite (sp51)) :=
  propLogic74 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1253 : ¬(Countable (sp51)) :=
  propLogic74 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1254 : ¬(FirstCountableTopology (sp51)) :=
  propLogic76 _ _ _ Shared02.fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1255 : ¬(SecondCountableTopology (sp51)) :=
  propLogic74 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1256 : BaireSpace (sp51) :=
  propLogic75 _ _ _ Shared02.fact188 Shared02.fact513 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1257 : T0Space (sp51) :=
  propLogic75 _ _ _ Shared02.fact209 Shared02.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1258 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact184 Shared03.fact363 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1259 : ¬(T1Space (sp54)) :=
  propLogic54 _ _ _ Shared03.fact366 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact356 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1261 : ¬(T2Space (sp54)) :=
  propLogic54 _ _ _ Shared03.fact367 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1262 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact202 Shared03.fact350 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact368 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic48 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1269 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact198 Shared03.fact345 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1270 : ¬(CompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1271 : LocallyCompactSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact196 Shared03.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1272 : PrespectralSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact197 Shared03.fact342 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact190 Shared03.fact340 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic54 _ _ _ Shared03.fact369 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1276 : ¬(Finite (sp54)) :=
  propLogic48 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1277 : ¬(Countable (sp54)) :=
  propLogic48 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1278 : ¬(FirstCountableTopology (sp54)) :=
  propLogic54 _ _ _ Shared03.fact354 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1279 : ¬(SecondCountableTopology (sp54)) :=
  propLogic48 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1280 : BaireSpace (sp54) :=
  propLogic72 _ _ _ Shared02.fact188 Shared03.fact336 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1281 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared02.fact209 Shared03.fact365 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1282 : TopologyByExample.TDSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact184 Shared03.fact358 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1283 : T1Space (sp69) :=
  propLogic44 _ _ _ Shared02.fact179 Shared03.fact328 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic42 _ _ _ Shared02.fact486 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1285 : ¬(T2Space (sp69)) :=
  propLogic42 _ _ _ Shared02.fact496 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1286 : TopologyByExample.DSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact202 Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic42 _ _ _ Shared03.fact330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic42 _ _ _ Shared03.fact331 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic42 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic42 _ _ _ Shared03.fact359 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic42 _ _ _ Shared03.fact333 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic42 _ _ _ Shared03.fact332 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1293 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact198 Shared03.fact344 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1294 : ¬(CompactSpace (sp69)) :=
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1295 : LocallyCompactSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact196 Shared03.fact343 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1296 : PrespectralSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact197 Shared03.fact341 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact190 Shared03.fact339 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic46 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic42 _ _ _ Shared02.fact500 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1300 : ¬(Finite (sp69)) :=
  propLogic42 _ _ _ Shared03.fact352 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1301 : ¬(Countable (sp69)) :=
  propLogic42 _ _ _ Shared03.fact348 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1302 : ¬(FirstCountableTopology (sp69)) :=
  propLogic42 _ _ _ Shared03.fact325 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1303 : ¬(SecondCountableTopology (sp69)) :=
  propLogic42 _ _ _ Shared03.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1304 : BaireSpace (sp69) :=
  propLogic44 _ _ _ Shared02.fact188 Shared03.fact335 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1305 : T0Space (sp69) :=
  propLogic44 _ _ _ Shared02.fact209 Shared03.fact364 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp66)) :=
  propLogic54 _ _ _ Shared02.fact536 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1307 : ¬(T1Space (sp66)) :=
  propLogic54 _ _ _ Shared02.fact539 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact891 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1309 : ¬(T2Space (sp66)) :=
  propLogic54 _ _ _ Shared01.fact895 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1310 : TopologyByExample.DSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact202 Shared02.fact524 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1311 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact210 Shared02.fact512 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1312 : TopologyByExample.SoberSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact208 Shared02.fact511 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic48 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic48 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic48 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic48 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1317 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact198 Shared02.fact520 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1318 : ¬(CompactSpace (sp66)) :=
  propLogic48 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1319 : LocallyCompactSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact196 Shared02.fact510 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1320 : PrespectralSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact197 Shared02.fact509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1321 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact190 Shared01.fact887 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic48 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic54 _ _ _ Shared01.fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1324 : ¬(Finite (sp66)) :=
  propLogic48 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1325 : ¬(Countable (sp66)) :=
  propLogic48 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1326 : ¬(FirstCountableTopology (sp66)) :=
  propLogic54 _ _ _ Shared01.fact760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1327 : ¬(SecondCountableTopology (sp66)) :=
  propLogic48 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1328 : BaireSpace (sp66) :=
  propLogic72 _ _ _ Shared02.fact188 Shared01.fact886 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1329 : T0Space (sp66) :=
  propLogic72 _ _ _ Shared02.fact209 Shared02.fact523 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1331 : ¬(T1Space (sp29)) :=
  propLogic76 _ _ _ Shared02.fact431 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1332 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact422 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1333 : ¬(T2Space (sp29)) :=
  propLogic76 _ _ _ Shared02.fact432 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1334 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1335 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1336 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1337 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1338 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1339 : TopologyByExample.BSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact77 fact444 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1340 : TopologyByExample.CSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact80 Shared02.fact412 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1341 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact91 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1342 : ¬(CompactSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1343 : LocallyCompactSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact90 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1344 : PrespectralSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact87 fact454 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1345 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact84 fact270 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1347 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic76 _ _ _ Shared02.fact434 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1348 : ¬(Finite (sp29)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1349 : ¬(Countable (sp29)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1350 : ¬(FirstCountableTopology (sp29)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1351 : ¬(SecondCountableTopology (sp29)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1352 : BaireSpace (sp29) :=
  propLogic75 _ _ _ Shared03.fact79 Shared02.fact411 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1353 : T0Space (sp29) :=
  propLogic75 _ _ _ Shared03.fact101 Shared02.fact430 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1354 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact942 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1355 : ¬(T1Space (sp34)) :=
  propLogic76 _ _ _ Shared03.fact944 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1356 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact937 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1357 : ¬(T2Space (sp34)) :=
  propLogic76 _ _ _ Shared03.fact945 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1358 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact934 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1359 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact946 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1360 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact941 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1361 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic76 _ _ _ Shared03.fact927 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1362 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact98 Shared03.fact939 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1363 : TopologyByExample.BSpace (sp55) :=
  propLogic44 _ _ _ Shared03.fact262 Shared03.fact236 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : TopologyByExample.BSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact77 fact1363 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1365 : TopologyByExample.CSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact80 Shared03.fact929 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1366 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact91 Shared03.fact932 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1367 : ¬(CompactSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1368 : LocallyCompactSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact90 Shared03.fact938 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1369 : PrespectralSpace (sp55) :=
  propLogic44 _ _ _ fact183 Shared03.fact242 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : PrespectralSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact87 fact1369 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1371 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact84 Shared03.fact930 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1372 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic76 _ _ _ Shared03.fact947 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1374 : ¬(Finite (sp34)) :=
  propLogic74 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1375 : ¬(Countable (sp34)) :=
  propLogic74 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1376 : ¬(FirstCountableTopology (sp34)) :=
  propLogic76 _ _ _ Shared03.fact936 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1377 : ¬(SecondCountableTopology (sp34)) :=
  propLogic74 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1378 : BaireSpace (sp34) :=
  propLogic75 _ _ _ Shared03.fact79 Shared03.fact928 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1379 : T0Space (sp34) :=
  propLogic75 _ _ _ Shared03.fact101 Shared03.fact943 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic42 _ _ _ Shared03.fact278 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1381 : ¬(T1Space (sp63)) :=
  propLogic42 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1382 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic42 _ _ _ Shared03.fact275 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1383 : ¬(T2Space (sp63)) :=
  propLogic42 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1384 : TopologyByExample.DSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact94 Shared03.fact265 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1385 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact103 Shared03.fact267 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1386 : TopologyByExample.SoberSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact100 Shared03.fact266 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic42 _ _ _ Shared03.fact261 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1388 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact98 Shared03.fact276 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1389 : TopologyByExample.BSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact77 Shared03.fact262 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1390 : TopologyByExample.CSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact80 Shared03.fact263 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1391 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact91 Shared03.fact272 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1392 : ¬(CompactSpace (sp63)) :=
  propLogic46 _ _ _ Shared03.fact86 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1393 : LocallyCompactSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact90 Shared03.fact264 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1394 : PrespectralSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact87 fact183 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1395 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact84 Shared03.fact270 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1396 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic46 _ _ _ Shared03.fact96 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1397 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic42 _ _ _ Shared03.fact283 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1398 : ¬(Finite (sp63)) :=
  propLogic46 _ _ _ Shared03.fact85 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1399 : ¬(Countable (sp63)) :=
  propLogic46 _ _ _ Shared03.fact92 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1400 : ¬(FirstCountableTopology (sp63)) :=
  propLogic42 _ _ _ Shared03.fact260 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1401 : ¬(SecondCountableTopology (sp63)) :=
  propLogic46 _ _ _ Shared03.fact99 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1402 : BaireSpace (sp63) :=
  propLogic44 _ _ _ Shared03.fact79 Shared03.fact268 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1403 : T0Space (sp63) :=
  propLogic44 _ _ _ Shared03.fact101 Shared03.fact279 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1404 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact428 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1405 : ¬(T1Space (sp10)) :=
  propLogic74 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic74 _ _ _ Shared01.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1407 : ¬(T2Space (sp10)) :=
  propLogic74 _ _ _ Shared01.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1408 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact419 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1409 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact433 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1410 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact426 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1411 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic76 _ _ _ Shared02.fact404 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1412 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1413 : TopologyByExample.BSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact224 fact444 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1414 : TopologyByExample.CSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact232 Shared02.fact412 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1415 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact244 Shared02.fact417 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1416 : CompactSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact235 Shared02.fact415 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1417 : LocallyCompactSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact257 Shared02.fact423 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1418 : PrespectralSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact239 fact454 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1419 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact233 fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1420 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic74 _ _ _ Shared01.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic74 _ _ _ Shared01.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1422 : ¬(Finite (sp10)) :=
  propLogic74 _ _ _ Shared01.fact249 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1423 : ¬(Countable (sp10)) :=
  propLogic74 _ _ _ Shared01.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1424 : ¬(FirstCountableTopology (sp10)) :=
  propLogic76 _ _ _ Shared02.fact421 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1425 : ¬(SecondCountableTopology (sp10)) :=
  propLogic74 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1426 : BaireSpace (sp10) :=
  propLogic75 _ _ _ Shared01.fact229 Shared02.fact411 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1427 : T0Space (sp10) :=
  propLogic75 _ _ _ Shared01.fact271 Shared02.fact430 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1428 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic76 _ _ _ Shared03.fact942 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1429 : ¬(T1Space (sp13)) :=
  propLogic74 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1430 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic74 _ _ _ Shared01.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1431 : ¬(T2Space (sp13)) :=
  propLogic74 _ _ _ Shared01.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1432 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic76 _ _ _ Shared03.fact934 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1433 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic76 _ _ _ Shared03.fact946 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1434 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic76 _ _ _ Shared03.fact941 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1435 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic76 _ _ _ Shared03.fact927 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1436 : TopologyByExample.ScottTopologySpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact261 Shared03.fact939 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1437 : TopologyByExample.BSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact224 fact1363 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1438 : TopologyByExample.CSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact232 Shared03.fact929 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1439 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact244 Shared03.fact932 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1440 : CompactSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact235 Shared03.fact931 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1441 : LocallyCompactSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact257 Shared03.fact938 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1442 : PrespectralSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact239 fact1369 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1443 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact233 Shared03.fact930 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1444 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic74 _ _ _ Shared01.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1445 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic74 _ _ _ Shared01.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1446 : ¬(Finite (sp13)) :=
  propLogic74 _ _ _ Shared01.fact249 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1447 : ¬(Countable (sp13)) :=
  propLogic74 _ _ _ Shared01.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1448 : ¬(FirstCountableTopology (sp13)) :=
  propLogic76 _ _ _ Shared03.fact936 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1449 : ¬(SecondCountableTopology (sp13)) :=
  propLogic74 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1450 : BaireSpace (sp13) :=
  propLogic75 _ _ _ Shared01.fact229 Shared03.fact928 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1451 : T0Space (sp13) :=
  propLogic75 _ _ _ Shared01.fact271 Shared03.fact943 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1452 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic42 _ _ _ Shared03.fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1453 : ¬(T1Space (sp36)) :=
  propLogic46 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1454 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic46 _ _ _ Shared01.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1455 : ¬(T2Space (sp36)) :=
  propLogic46 _ _ _ Shared01.fact274 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1456 : TopologyByExample.DSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact247 Shared03.fact265 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1457 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact278 Shared03.fact267 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1458 : TopologyByExample.SoberSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact266 Shared03.fact266 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1459 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic42 _ _ _ Shared03.fact261 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1460 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact261 Shared03.fact276 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1461 : TopologyByExample.BSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact224 Shared03.fact262 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1462 : TopologyByExample.CSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact232 Shared03.fact263 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1463 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact244 Shared03.fact272 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1464 : CompactSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact235 Shared03.fact271 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1465 : LocallyCompactSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact257 Shared03.fact264 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1466 : PrespectralSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact239 fact183 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1467 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact233 Shared03.fact270 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1468 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic46 _ _ _ Shared01.fact248 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1469 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic46 _ _ _ Shared01.fact285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1470 : ¬(Finite (sp36)) :=
  propLogic46 _ _ _ Shared01.fact249 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1471 : ¬(Countable (sp36)) :=
  propLogic46 _ _ _ Shared01.fact246 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1472 : ¬(FirstCountableTopology (sp36)) :=
  propLogic42 _ _ _ Shared03.fact260 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1473 : ¬(SecondCountableTopology (sp36)) :=
  propLogic46 _ _ _ Shared01.fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1474 : BaireSpace (sp36) :=
  propLogic44 _ _ _ Shared01.fact229 Shared03.fact268 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1475 : T0Space (sp36) :=
  propLogic44 _ _ _ Shared01.fact271 Shared03.fact279 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1476 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic44 _ _ _ Shared03.fact269 Shared03.fact239 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1477 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic42 _ _ _ Shared03.fact632 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1478 : ¬(T1Space (sp40)) :=
  propLogic42 _ _ _ Shared03.fact636 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic42 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1480 : ¬(T2Space (sp40)) :=
  propLogic42 _ _ _ Shared03.fact638 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1481 : TopologyByExample.DSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact202 Shared03.fact617 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1482 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact210 Shared03.fact639 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1483 : TopologyByExample.SoberSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact208 Shared03.fact631 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1484 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1485 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic46 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1486 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic46 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1487 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic46 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1488 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact198 Shared03.fact613 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1489 : ¬(CompactSpace (sp40)) :=
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1490 : LocallyCompactSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact196 Shared03.fact624 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1491 : PrespectralSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact197 Shared03.fact610 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1492 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic42 _ _ _ Shared03.fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1493 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic46 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic42 _ _ _ Shared03.fact642 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1495 : ¬(Finite (sp40)) :=
  propLogic46 _ _ _ Shared02.fact203 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1496 : ¬(Countable (sp40)) :=
  propLogic46 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1497 : FirstCountableTopology (sp40) :=
  propLogic44 _ _ _ Shared02.fact204 Shared03.fact621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1498 : ¬(SecondCountableTopology (sp40)) :=
  propLogic46 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1499 : BaireSpace (sp40) :=
  propLogic44 _ _ _ Shared02.fact188 Shared03.fact602 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1500 : T0Space (sp40) :=
  propLogic44 _ _ _ Shared02.fact209 Shared03.fact634 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1501 : TopologyByExample.TDSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact184 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1502 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h3127 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h3127
private theorem fact1503 : ¬(T1Space (sp60)) :=
  have _h3126 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic42 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1504 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3131 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic65 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1505 : ¬(T2Space (sp60)) :=
  have _h3135 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic42 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1506 : TopologyByExample.DSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact202 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1507 : TopologyByExample.SoberSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact208 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1508 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic2 _ _ fact1507 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1509 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h3145 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3146 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic46 _ _ _ Shared02.fact183 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1510 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h3149 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3150 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic66 _ _ _ _ _ Shared02.fact206 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1511 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h3153 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3154 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic46 _ _ _ Shared02.fact186 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1512 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h3157 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3158 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic46 _ _ _ Shared02.fact185 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1513 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact198 Shared02.fact161 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1514 : ¬(CompactSpace (sp60)) :=
  have _h3163 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3164 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1515 : LocallyCompactSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact196 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1516 : PrespectralSpace (sp60) :=
  propLogic64 _ _ _ Shared02.fact197 Shared02.fact159 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1517 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h3171 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3172 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic89 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h3175 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3176 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic42 _ _ _ Shared02.fact167 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1519 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3179 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3180 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic42 _ _ _ Shared02.fact176 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1520 : ¬(Finite (sp60)) :=
  have _h3183 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3184 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic42 _ _ _ Shared02.fact164 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1521 : ¬(Countable (sp60)) :=
  have _h3187 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3188 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic46 _ _ _ Shared02.fact201 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1522 : FirstCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared02.fact204 Shared02.fact165 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1523 : ¬(SecondCountableTopology (sp60)) :=
  have _h3193 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic32 _ _ Shared02.fact207 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1524 : BaireSpace (sp60) :=
  have _h3196 : Nonempty TopologyByExample.OmegaOne := condition621
  have _h3197 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1502
  propLogic68 _ _ _ _ _ _ _ Shared02.fact188 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1525 : T0Space (sp60) :=
  propLogic64 _ _ _ Shared02.fact209 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1526 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic43 _ _ fact694 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1527 : Nonempty (sp48) := by
  have h3205 : Nonempty TopologyByExample.OmegaOne := condition621
  let : Nonempty TopologyByExample.OmegaOne := h3205
  have h3204 : Nonempty (sp48) := inferInstance
  exact h3204
private theorem fact1528 : ¬(T1Space (sp27)) :=
  have _h3206 : Nonempty (sp48) := condition1527
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3209 : Nonempty (sp48) := condition1527
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1530 : ¬(T2Space (sp27)) :=
  have _h3212 : Nonempty (sp48) := condition1527
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1531 : TopologyByExample.DSpace (sp27) :=
  propLogic45 _ _ fact698 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic43 _ _ fact699 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic43 _ _ fact700 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic81 _ _ fact701 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact702 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic43 _ _ fact703 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic43 _ _ fact704 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1538 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic45 _ _ fact705 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1539 : ¬(CompactSpace (sp27)) :=
  propLogic43 _ _ fact706 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1540 : LocallyCompactSpace (sp27) :=
  propLogic45 _ _ fact707 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1541 : PrespectralSpace (sp27) :=
  propLogic45 _ _ fact708 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic45 _ _ fact709 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic43 _ _ fact710 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3241 : Nonempty (sp48) := condition1527
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1545 : ¬(Finite (sp27)) :=
  propLogic43 _ _ fact712 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1546 : ¬(Countable (sp27)) :=
  propLogic43 _ _ fact713 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1547 : FirstCountableTopology (sp27) :=
  propLogic45 _ _ fact714 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1548 : ¬(SecondCountableTopology (sp27)) :=
  propLogic43 _ _ fact715 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1549 : BaireSpace (sp27) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1550 : T0Space (sp27) :=
  propLogic45 _ _ fact717 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic42 _ _ _ Shared03.fact449 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1552 : ¬(T1Space (sp64)) :=
  propLogic42 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic42 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1554 : ¬(T2Space (sp64)) :=
  propLogic42 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1555 : TopologyByExample.DSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact202 Shared03.fact460 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1556 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact210 Shared03.fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1557 : TopologyByExample.SoberSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact208 Shared03.fact461 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic42 _ _ _ Shared03.fact453 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1559 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic46 _ _ _ Shared02.fact206 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic46 _ _ _ Shared02.fact186 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic46 _ _ _ Shared02.fact185 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact198 Shared03.fact442 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : ¬(CompactSpace (sp64)) :=
  propLogic46 _ _ _ Shared02.fact191 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : LocallyCompactSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact196 Shared03.fact441 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : PrespectralSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact197 Shared03.fact438 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact190 Shared02.fact883 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic46 _ _ _ Shared02.fact205 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic42 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : ¬(Finite (sp64)) :=
  propLogic42 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : ¬(Countable (sp64)) :=
  propLogic46 _ _ _ Shared02.fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : FirstCountableTopology (sp64) :=
  propLogic44 _ _ _ Shared02.fact204 Shared03.fact486 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : ¬(SecondCountableTopology (sp64)) :=
  propLogic46 _ _ _ Shared02.fact207 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : BaireSpace (sp64) :=
  propLogic44 _ _ _ Shared02.fact188 Shared01.fact295 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : T0Space (sp64) :=
  propLogic44 _ _ _ Shared02.fact209 Shared03.fact451 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : TopologyByExample.TDSpace (sp67) :=
  propLogic31 _ _ Shared02.fact184 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1576 : ¬(T1Space (sp67)) :=
  have _h3306 : Nonempty TopologyByExample.OmegaOne := condition621
  propLogic47 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h3309 : Nonempty TopologyByExample.OmegaOne := condition621
  propLogic47 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1578 : ¬(T2Space (sp67)) :=
  have _h3312 : Nonempty TopologyByExample.OmegaOne := condition621
  propLogic47 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1579 : TopologyByExample.DSpace (sp67) :=
  propLogic31 _ _ Shared02.fact202 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1580 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic31 _ _ Shared02.fact210 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1581 : TopologyByExample.SoberSpace (sp67) :=
  propLogic31 _ _ Shared02.fact208 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1582 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic32 _ _ Shared02.fact183 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OmegaOne)))
private theorem fact1583 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic98 _ _ _ Shared02.fact206 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1584 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic39 _ _ Shared02.fact186 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1585 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic39 _ _ Shared02.fact185 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic31 _ _ Shared02.fact198 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1587 : ¬(CompactSpace (sp67)) :=
  propLogic39 _ _ Shared02.fact191 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1588 : LocallyCompactSpace (sp67) :=
  propLogic31 _ _ Shared02.fact196 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1589 : PrespectralSpace (sp67) :=
  propLogic31 _ _ Shared02.fact197 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic31 _ _ Shared02.fact190 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic39 _ _ Shared02.fact205 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h3341 : Nonempty TopologyByExample.OmegaOne := condition621
  propLogic47 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1593 : ¬(Finite (sp67)) :=
  propLogic39 _ _ Shared02.fact203 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1594 : ¬(Countable (sp67)) :=
  propLogic39 _ _ Shared02.fact201 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1595 : FirstCountableTopology (sp67) :=
  propLogic31 _ _ Shared02.fact204 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1596 : ¬(SecondCountableTopology (sp67)) :=
  propLogic39 _ _ Shared02.fact207 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1597 : BaireSpace (sp67) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1598 : T0Space (sp67) :=
  propLogic31 _ _ Shared02.fact209 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OmegaOne)))
-- 00000000001101000000000: sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact9, fact10, fact12, fact14, fact15, fact17, fact18, fact20, fact21, fact22, fact23, fact24, fact26, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact9) (dec_false fact10) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_true fact17) (dec_false fact18) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact31, realises33⟩
-- 00000000101101000000000: sum(real-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (11520 : Nat).testBit i.val) :=
  Core.mk_realises 11520 (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_true fact40) (dec_false fact41) (dec_true fact42) (dec_true fact43) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11520 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact55, realises34⟩
-- 00000000001111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) := ⟨fact56, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact56) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact81, realises41⟩
-- 00000000101111000000000: open-extension(sum(real-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact82, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (15616 : Nat).testBit i.val) :=
  Core.mk_realises 15616 (dec_false fact82) (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_true fact93) (dec_true fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact106, realises42⟩
-- 00000000000101100000000: sum(product(omega-one, cantor-two-origins), product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (26624 : Nat).testBit i.val) :=
  Core.mk_realises 26624 (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_true fact118) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact130, realises43⟩
-- 00001000000101100000000: sum(product(cofinite-naturals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26640 : Nat).testBit i.val) :=
  Core.mk_realises 26640 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_true fact142) (dec_false fact143) (dec_true fact144) (dec_true fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26640 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact154, realises45⟩
-- 00000000011101100000000: sum(discrete-reals, sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact156, fact158, fact160, fact162, fact164, fact166, fact168, fact170, fact172, fact175, fact177, fact179, fact180, fact182, fact186, fact188, fact189, fact191, fact192, fact193, fact195, fact196, fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (28160 : Nat).testBit i.val) :=
  Core.mk_realises 28160 (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164) (dec_false fact166) (dec_false fact168) (dec_false fact170) (dec_false fact172) (dec_true fact175) (dec_true fact177) (dec_true fact179) (dec_false fact180) (dec_true fact182) (dec_true fact186) (dec_false fact188) (dec_false fact189) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact195) (dec_false fact196) (dec_false fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28160 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact200, realises49⟩
-- 00000000111101100000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact202, fact204, fact206, fact208, fact210, fact212, fact214, fact216, fact218, fact220, fact222, fact224, fact225, fact227, fact229, fact231, fact232, fact234, fact235, fact236, fact238, fact239, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (28416 : Nat).testBit i.val) :=
  Core.mk_realises 28416 (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_false fact216) (dec_true fact218) (dec_true fact220) (dec_true fact222) (dec_true fact224) (dec_false fact225) (dec_true fact227) (dec_true fact229) (dec_false fact231) (dec_false fact232) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact238) (dec_false fact239) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28416 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact243, realises50⟩
-- 00000000011111100000000: sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact155, fact157, fact159, fact161, fact163, fact165, fact167, fact169, fact171, fact174, fact176, fact178, fact244, fact181, fact185, fact187, fact245, fact190, fact246, fact247, fact194, fact248, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (32256 : Nat).testBit i.val) :=
  Core.mk_realises 32256 (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165) (dec_false fact167) (dec_false fact169) (dec_false fact171) (dec_true fact174) (dec_true fact176) (dec_true fact178) (dec_true fact244) (dec_true fact181) (dec_true fact185) (dec_false fact187) (dec_false fact245) (dec_false fact190) (dec_false fact246) (dec_false fact247) (dec_false fact194) (dec_false fact248) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32256 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact199, realises57⟩
-- 00000000111111100000000: sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact201, fact203, fact205, fact207, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact223, fact249, fact226, fact228, fact230, fact250, fact233, fact251, fact252, fact237, fact253, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (32512 : Nat).testBit i.val) :=
  Core.mk_realises 32512 (dec_false fact201) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_true fact217) (dec_true fact219) (dec_true fact221) (dec_true fact223) (dec_true fact249) (dec_true fact226) (dec_true fact228) (dec_false fact230) (dec_false fact250) (dec_false fact233) (dec_false fact251) (dec_false fact252) (dec_false fact237) (dec_false fact253) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact242, realises58⟩
-- 00000000001101010000000: sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (44032 : Nat).testBit i.val) :=
  Core.mk_realises 44032 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_true fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact279, realises96⟩
-- 00000000101101010000000: sum(real-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (44288 : Nat).testBit i.val) :=
  Core.mk_realises 44288 (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact303, realises97⟩
-- 00000000001111010000000: open-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact304, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (48128 : Nat).testBit i.val) :=
  Core.mk_realises 48128 (dec_false fact304) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_true fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact328, realises104⟩
-- 00000000101111010000000: open-extension(sum(real-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact329, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (48384 : Nat).testBit i.val) :=
  Core.mk_realises 48384 (dec_false fact329) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_true fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact353, realises105⟩
-- 00000000000101110000000: sum(omega-one, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59392 : Nat).testBit i.val) :=
  Core.mk_realises 59392 (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact377, realises106⟩
-- 10000000000101110000000: sum(omega-one, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (59393 : Nat).testBit i.val) :=
  Core.mk_realises 59393 (dec_true fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_true fact391) (dec_true fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59393 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact401, realises107⟩
-- 00001000000101110000000: sum(omega-one, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59408 : Nat).testBit i.val) :=
  Core.mk_realises 59408 (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact413) (dec_false fact414) (dec_true fact415) (dec_true fact416) (dec_true fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact425, realises108⟩
-- 00000000011101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact427, fact429, fact431, fact433, fact435, fact437, fact439, fact441, fact443, fact446, fact448, fact450, fact451, fact453, fact456, fact458, fact459, fact461, fact462, fact463, fact465, fact466, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (60928 : Nat).testBit i.val) :=
  Core.mk_realises 60928 (dec_false fact427) (dec_false fact429) (dec_false fact431) (dec_false fact433) (dec_false fact435) (dec_false fact437) (dec_false fact439) (dec_false fact441) (dec_false fact443) (dec_true fact446) (dec_true fact448) (dec_true fact450) (dec_false fact451) (dec_true fact453) (dec_true fact456) (dec_true fact458) (dec_false fact459) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact465) (dec_false fact466) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (60928 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact470, realises112⟩
-- 00000000111101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact472, fact474, fact476, fact478, fact480, fact482, fact484, fact486, fact488, fact490, fact492, fact494, fact495, fact497, fact499, fact501, fact502, fact504, fact505, fact506, fact508, fact509, fact511⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (61184 : Nat).testBit i.val) :=
  Core.mk_realises 61184 (dec_false fact472) (dec_false fact474) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_true fact492) (dec_true fact494) (dec_false fact495) (dec_true fact497) (dec_true fact499) (dec_true fact501) (dec_false fact502) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact508) (dec_false fact509) (dec_false fact511)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (61184 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact513, realises113⟩
-- 00000000011111110000000: sum(either-or, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (65024 : Nat).testBit i.val) :=
  Core.mk_realises 65024 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_true fact524) (dec_true fact525) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact538, realises120⟩
-- 00000000111111110000000: sum(either-or, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (65280 : Nat).testBit i.val) :=
  Core.mk_realises 65280 (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_true fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_true fact552) (dec_true fact553) (dec_true fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact563, realises121⟩
-- 00000000011111111000000: sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact426, fact428, fact430, fact432, fact434, fact436, fact438, fact440, fact442, fact445, fact447, fact449, fact526, fact452, fact455, fact457, fact564, fact460, fact565, fact566, fact464, fact567, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (130560 : Nat).testBit i.val) :=
  Core.mk_realises 130560 (dec_false fact426) (dec_false fact428) (dec_false fact430) (dec_false fact432) (dec_false fact434) (dec_false fact436) (dec_false fact438) (dec_false fact440) (dec_false fact442) (dec_true fact445) (dec_true fact447) (dec_true fact449) (dec_true fact526) (dec_true fact452) (dec_true fact455) (dec_true fact457) (dec_true fact564) (dec_false fact460) (dec_false fact565) (dec_false fact566) (dec_false fact464) (dec_false fact567) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact469, realises128⟩
-- 00000000111111111000000: sum(nat-upper-alexandrov, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact471, fact473, fact475, fact477, fact479, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact551, fact496, fact498, fact500, fact568, fact503, fact569, fact570, fact507, fact571, fact510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (130816 : Nat).testBit i.val) :=
  Core.mk_realises 130816 (dec_false fact471) (dec_false fact473) (dec_false fact475) (dec_false fact477) (dec_false fact479) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_true fact487) (dec_true fact489) (dec_true fact491) (dec_true fact493) (dec_true fact551) (dec_true fact496) (dec_true fact498) (dec_true fact500) (dec_true fact568) (dec_false fact503) (dec_false fact569) (dec_false fact570) (dec_false fact507) (dec_false fact571) (dec_false fact510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact512, realises129⟩
-- 00000000000101100000100: sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  Core.mk_realises 1075200 (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_false fact584) (dec_true fact585) (dec_true fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact595, realises243⟩
-- 10001000000101100000100: sum(omega-one, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  Core.mk_realises 1075217 (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact619, realises246⟩
-- 00000000000111100000100: open-extension(sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact620, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  Core.mk_realises 1079296 (dec_false fact620) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact645, realises253⟩
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_true fact659) (dec_true fact660) (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_false fact667) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact669, realises295⟩
-- 10000000000101110000100: sum(omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness296 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises296 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  Core.mk_realises 1107969 (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_true fact683) (dec_true fact684) (dec_true fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact693, realises296⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact717, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact741, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared01.fact1114, fact742, fact743, fact744, Shared01.fact1102, Shared01.fact1116, Shared01.fact1112, Shared01.fact1089, Shared01.fact1109, Shared01.fact1090, Shared01.fact1091, Shared01.fact1097, Shared01.fact1095, Shared01.fact1106, Shared01.fact1096, Shared01.fact1094, Shared01.fact1108, fact745, Shared01.fact1103, Shared01.fact1101, Shared01.fact1105, Shared01.fact1111, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true Shared01.fact1114) (dec_true fact742) (dec_false fact743) (dec_false fact744) (dec_true Shared01.fact1102) (dec_false Shared01.fact1116) (dec_false Shared01.fact1112) (dec_false Shared01.fact1089) (dec_false Shared01.fact1109) (dec_false Shared01.fact1090) (dec_false Shared01.fact1091) (dec_true Shared01.fact1097) (dec_false Shared01.fact1095) (dec_true Shared01.fact1106) (dec_true Shared01.fact1096) (dec_true Shared01.fact1094) (dec_false Shared01.fact1108) (dec_false fact745) (dec_false Shared01.fact1103) (dec_false Shared01.fact1101) (dec_true Shared01.fact1105) (dec_false Shared01.fact1111) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared01.fact1115, realises299⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact747, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact747) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact771, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact772, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true fact772) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact796, realises306⟩
-- 11001110000101000000001: product(line-two-origins, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness533 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact799, fact800, fact803, fact804, fact806, fact809, fact808, fact810, fact811, fact812, fact813, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact832, fact834, fact836⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises533 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  Core.mk_realises 4204659 (dec_true fact799) (dec_true fact800) (dec_false fact803) (dec_false fact804) (dec_true fact806) (dec_true fact809) (dec_true fact808) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact832) (dec_false fact834) (dec_true fact836)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow533 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact838, realises533⟩
-- 00000000001101000000001: closed-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness536 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises536 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  Core.mk_realises 4205568 (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_true fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow536 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact862, realises536⟩
-- 11001110000111000000001: product(telophase, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness546 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact863, fact864, fact866, fact867, fact868, fact870, fact869, fact872, fact874, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact885, fact886, fact888, fact890, fact891, fact892, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises546 : Core.studyRow ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  Core.mk_realises 4208755 (dec_true fact863) (dec_true fact864) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_true fact870) (dec_true fact869) (dec_false fact872) (dec_false fact874) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact885) (dec_false fact886) (dec_false fact888) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_true fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow546 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact894, realises546⟩
-- 00000000000101100000001: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness552 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises552 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  Core.mk_realises 4220928 (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_false fact907) (dec_true fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow552 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact918, realises552⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact930) (dec_false fact931) (dec_true fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact942, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact966, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact967) (dec_true fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact990, realises556⟩
-- 00001110000101100000001: sum(omega-one, product(poset-two-zeros, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness557 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) := ⟨fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises557 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  Core.mk_realises 4221040 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow557 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1014, realises557⟩
-- 00000000011101100000001: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness562 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises562 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  Core.mk_realises 4222464 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_true fact1024) (dec_true fact1025) (dec_true fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow562 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1038, realises562⟩
-- 00000000111101100000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness563 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1049, fact1050, fact1051, fact1052, fact1053, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises563 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  Core.mk_realises 4222720 (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1047) (dec_true fact1049) (dec_true fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow563 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1064, realises563⟩
-- 00001110111101100000001: sum(discrete-reals, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness564 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises564 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  Core.mk_realises 4222832 (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073) (dec_true fact1074) (dec_true fact1075) (dec_true fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow564 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1088, realises564⟩
-- 10001110000111100000001: product(poset-two-zeros, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness571 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact1089, fact1091, fact1092, fact1093, fact1094, fact1096, fact1095, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises571 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  Core.mk_realises 4225137 (dec_true fact1089) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_true fact1096) (dec_true fact1095) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_true fact1102) (dec_true fact1103) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow571 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact1115, realises571⟩
-- 00000000011111100000001: sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness575 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact8, fact1124, fact11, fact13, fact1125, fact16, fact1126, fact19, fact1127, fact1128, fact1129, fact1130, fact25, fact27, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises575 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  Core.mk_realises 4226560 (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact8) (dec_true fact1124) (dec_true fact11) (dec_true fact13) (dec_true fact1125) (dec_true fact16) (dec_true fact1126) (dec_false fact19) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact25) (dec_false fact27) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow575 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact30, realises575⟩
-- 00000000111111100000001: sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness576 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨Shared03.fact886, Shared03.fact888, Shared03.fact880, Shared03.fact889, Shared03.fact877, Shared03.fact890, Shared03.fact885, Shared03.fact870, Shared03.fact883, fact1048, Shared03.fact872, Shared03.fact875, Shared03.fact874, Shared03.fact881, fact1054, Shared03.fact873, Shared03.fact882, Shared03.fact891, Shared03.fact878, Shared03.fact876, Shared03.fact879, Shared03.fact884, Shared03.fact871⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises576 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  Core.mk_realises 4226816 (dec_false Shared03.fact886) (dec_false Shared03.fact888) (dec_false Shared03.fact880) (dec_false Shared03.fact889) (dec_false Shared03.fact877) (dec_false Shared03.fact890) (dec_false Shared03.fact885) (dec_false Shared03.fact870) (dec_true Shared03.fact883) (dec_true fact1048) (dec_true Shared03.fact872) (dec_true Shared03.fact875) (dec_true Shared03.fact874) (dec_true Shared03.fact881) (dec_true fact1054) (dec_false Shared03.fact873) (dec_false Shared03.fact882) (dec_false Shared03.fact891) (dec_false Shared03.fact878) (dec_false Shared03.fact876) (dec_false Shared03.fact879) (dec_false Shared03.fact884) (dec_true Shared03.fact871)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow576 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared03.fact887, realises576⟩
-- 00001110111111100000001: product(poset-two-zeros, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness577 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨Shared03.fact660, Shared03.fact662, Shared03.fact654, Shared03.fact663, Shared03.fact651, Shared03.fact664, Shared03.fact659, Shared03.fact644, Shared03.fact657, fact173, Shared03.fact646, Shared03.fact649, Shared03.fact648, Shared03.fact655, fact184, Shared03.fact647, Shared03.fact656, Shared03.fact665, Shared03.fact652, Shared03.fact650, Shared03.fact653, Shared03.fact658, Shared03.fact645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises577 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  Core.mk_realises 4226928 (dec_false Shared03.fact660) (dec_false Shared03.fact662) (dec_false Shared03.fact654) (dec_false Shared03.fact663) (dec_true Shared03.fact651) (dec_true Shared03.fact664) (dec_true Shared03.fact659) (dec_false Shared03.fact644) (dec_true Shared03.fact657) (dec_true fact173) (dec_true Shared03.fact646) (dec_true Shared03.fact649) (dec_true Shared03.fact648) (dec_true Shared03.fact655) (dec_true fact184) (dec_false Shared03.fact647) (dec_false Shared03.fact656) (dec_false Shared03.fact665) (dec_false Shared03.fact652) (dec_false Shared03.fact650) (dec_false Shared03.fact653) (dec_false Shared03.fact658) (dec_true Shared03.fact645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow577 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared03.fact661, realises577⟩
-- 00000000001101010000001: closed-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness619 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises619 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  Core.mk_realises 4238336 (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144) (dec_true fact1145) (dec_false fact1146) (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow619 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1155, realises619⟩
-- 00000000001111010000001: sum(unit-interval-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness632 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises632 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  Core.mk_realises 4242432 (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow632 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1179, realises632⟩
-- 00001110101111010000001: sum(unit-interval-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness634 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨Shared03.fact972, Shared03.fact975, Shared03.fact967, Shared03.fact976, Shared03.fact965, Shared03.fact977, Shared03.fact971, Shared03.fact948, Shared03.fact970, Shared03.fact951, Shared03.fact959, Shared03.fact964, fact1180, Shared03.fact968, Shared03.fact962, Shared03.fact961, fact1181, Shared03.fact978, fact1182, fact1183, Shared03.fact966, fact1184, Shared03.fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises634 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  Core.mk_realises 4242800 (dec_false Shared03.fact972) (dec_false Shared03.fact975) (dec_false Shared03.fact967) (dec_false Shared03.fact976) (dec_true Shared03.fact965) (dec_true Shared03.fact977) (dec_true Shared03.fact971) (dec_false Shared03.fact948) (dec_true Shared03.fact970) (dec_false Shared03.fact951) (dec_true Shared03.fact959) (dec_true Shared03.fact964) (dec_true fact1180) (dec_true Shared03.fact968) (dec_false Shared03.fact962) (dec_true Shared03.fact961) (dec_false fact1181) (dec_false Shared03.fact978) (dec_false fact1182) (dec_false fact1183) (dec_false Shared03.fact966) (dec_false fact1184) (dec_true Shared03.fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow634 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared03.fact974, realises634⟩
-- 00000000000101110000001: sum(omega-one, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness635 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises635 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  Core.mk_realises 4253696 (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_true fact1198) (dec_true fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow635 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1208, realises635⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1209, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact1209) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1233, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_true fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_false fact1246) (dec_true fact1247) (dec_true fact1248) (dec_true fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1257, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact1281, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_false fact1294) (dec_true fact1295) (dec_true fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1305, realises639⟩
-- 00001110000101110000001: sum(omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness640 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises640 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  Core.mk_realises 4253808 (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_true fact1317) (dec_false fact1318) (dec_true fact1319) (dec_true fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow640 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1329, realises640⟩
-- 00000000011101110000001: sum(discrete-reals, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness644 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises644 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  Core.mk_realises 4255232 (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_true fact1339) (dec_true fact1340) (dec_true fact1341) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow644 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1353, realises644⟩
-- 00000000111101110000001: sum(discrete-reals, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness645 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1364, fact1365, fact1366, fact1367, fact1368, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises645 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  Core.mk_realises 4255488 (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1364) (dec_true fact1365) (dec_true fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow645 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1379, realises645⟩
-- 00001110111101110000001: sum(discrete-reals, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness646 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises646 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  Core.mk_realises 4255600 (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_false fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow646 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1403, realises646⟩
-- 00000000011111110000001: sum(either-or, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness656 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises656 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  Core.mk_realises 4259328 (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_true fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_true fact1426)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow656 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1427, realises656⟩
-- 00000000111111110000001: sum(either-or, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness657 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises657 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  Core.mk_realises 4259584 (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_true fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_true fact1450)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow657 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1451, realises657⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1475, realises658⟩
-- 00000000011111111000001: product(closed-ray-omega-one, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness667 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨Shared02.fact428, Shared02.fact431, Shared02.fact422, Shared02.fact432, Shared02.fact419, Shared02.fact433, Shared02.fact426, Shared02.fact404, Shared02.fact424, fact444, Shared02.fact412, Shared02.fact417, Shared02.fact415, Shared02.fact423, fact454, fact270, fact269, Shared02.fact434, Shared02.fact420, Shared02.fact418, Shared02.fact421, Shared02.fact425, Shared02.fact411⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises667 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  Core.mk_realises 4324864 (dec_false Shared02.fact428) (dec_false Shared02.fact431) (dec_false Shared02.fact422) (dec_false Shared02.fact432) (dec_false Shared02.fact419) (dec_false Shared02.fact433) (dec_false Shared02.fact426) (dec_false Shared02.fact404) (dec_false Shared02.fact424) (dec_true fact444) (dec_true Shared02.fact412) (dec_true Shared02.fact417) (dec_true Shared02.fact415) (dec_true Shared02.fact423) (dec_true fact454) (dec_true fact270) (dec_true fact269) (dec_false Shared02.fact434) (dec_false Shared02.fact420) (dec_false Shared02.fact418) (dec_false Shared02.fact421) (dec_false Shared02.fact425) (dec_true Shared02.fact411)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow667 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared02.fact430, realises667⟩
-- 00000000111111111000001: sum(omega-one-succ-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness668 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared03.fact942, Shared03.fact944, Shared03.fact937, Shared03.fact945, Shared03.fact934, Shared03.fact946, Shared03.fact941, Shared03.fact927, Shared03.fact939, fact1363, Shared03.fact929, Shared03.fact932, Shared03.fact931, Shared03.fact938, fact1369, Shared03.fact930, fact1476, Shared03.fact947, Shared03.fact935, Shared03.fact933, Shared03.fact936, Shared03.fact940, Shared03.fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises668 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  Core.mk_realises 4325120 (dec_false Shared03.fact942) (dec_false Shared03.fact944) (dec_false Shared03.fact937) (dec_false Shared03.fact945) (dec_false Shared03.fact934) (dec_false Shared03.fact946) (dec_false Shared03.fact941) (dec_false Shared03.fact927) (dec_true Shared03.fact939) (dec_true fact1363) (dec_true Shared03.fact929) (dec_true Shared03.fact932) (dec_true Shared03.fact931) (dec_true Shared03.fact938) (dec_true fact1369) (dec_true Shared03.fact930) (dec_true fact1476) (dec_false Shared03.fact947) (dec_false Shared03.fact935) (dec_false Shared03.fact933) (dec_false Shared03.fact936) (dec_false Shared03.fact940) (dec_true Shared03.fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow668 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared03.fact943, realises668⟩
-- 00001110111111111000001: omega-one-succ-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness669 : (¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T1Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (CompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneSuccScottSpace) := ⟨Shared03.fact278, Shared03.fact280, Shared03.fact275, Shared03.fact281, Shared03.fact265, Shared03.fact267, Shared03.fact266, Shared03.fact261, Shared03.fact276, Shared03.fact262, Shared03.fact263, Shared03.fact272, Shared03.fact271, Shared03.fact264, fact183, Shared03.fact270, Shared03.fact269, Shared03.fact283, Shared03.fact274, Shared03.fact273, Shared03.fact260, Shared03.fact277, Shared03.fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises669 : Core.studyRow (TopologyByExample.OmegaOneSuccScottSpace) = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  Core.mk_realises 4325232 (dec_false Shared03.fact278) (dec_false Shared03.fact280) (dec_false Shared03.fact275) (dec_false Shared03.fact281) (dec_true Shared03.fact265) (dec_true Shared03.fact267) (dec_true Shared03.fact266) (dec_false Shared03.fact261) (dec_true Shared03.fact276) (dec_true Shared03.fact262) (dec_true Shared03.fact263) (dec_true Shared03.fact272) (dec_true Shared03.fact271) (dec_true Shared03.fact264) (dec_true fact183) (dec_true Shared03.fact270) (dec_true Shared03.fact269) (dec_false Shared03.fact283) (dec_false Shared03.fact274) (dec_false Shared03.fact273) (dec_false Shared03.fact260) (dec_false Shared03.fact277) (dec_true Shared03.fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow669 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneSuccScottSpace), inferInstance, Shared03.fact279, realises669⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_true fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_true fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_false fact1498) (dec_true fact1499)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1500, realises784⟩
-- 10001110000101100000101: product(omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness785 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1501, fact1503, fact1504, fact1505, fact1506, fact1508, fact1507, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises785 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  Core.mk_realises 5269617 (dec_true fact1501) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1508) (dec_true fact1507) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_true fact1522) (dec_false fact1523) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow785 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1525, realises785⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1526) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1550, realises851⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_true fact1562) (dec_false fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_false fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1574, realises853⟩
-- 10001110000101110000101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness854 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Countable (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises854 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  Core.mk_realises 5302385 (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_true fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_false fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow854 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, fact1598, realises854⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
