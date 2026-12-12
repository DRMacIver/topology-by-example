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
import TopologyByExample.Theorems.HurewiczCubeSimplex
import TopologyByExample.Theorems.HurewiczSingKan
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KanHomotopyAbelian
import TopologyByExample.Theorems.KanHomotopyGroup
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
private noncomputable abbrev sp8 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp10 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp11 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp12 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp13 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp16 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp17 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp18 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp22 := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp25 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp29 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp34 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp35 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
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
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp57 := (TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp58 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp60 := (TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp61 := (TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp62 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private noncomputable abbrev sp67 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact798 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact1 : ¬(T1Space (sp5)) :=
  propLogic92 _ _ _ Shared03.fact801 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact766 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact3 : ¬(T2Space (sp5)) :=
  propLogic92 _ _ _ Shared01.fact772 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact783 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact795 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact796 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic92 _ _ _ Shared01.fact753 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic91 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic91 _ _ _ fact8 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact755 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact11 : TopologyByExample.CSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact308 Shared03.fact467 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact12 : TopologyByExample.CSpace (sp5) :=
  propLogic90 _ _ _ Shared03.fact778 fact11 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact13 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact314 Shared03.fact471 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact14 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared03.fact780 fact13 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact15 : ¬(CompactSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact774 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact16 : LocallyCompactSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact313 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact17 : LocallyCompactSpace (sp5) :=
  propLogic90 _ _ _ Shared03.fact779 fact16 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact18 : ¬(PrespectralSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact776 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact19 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic92 _ _ _ Shared03.fact309 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic91 _ _ _ fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact22 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic92 _ _ _ Shared01.fact773 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact23 : ¬(Finite (sp5)) :=
  propLogic92 _ _ _ Shared01.fact763 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact24 : ¬(Countable (sp5)) :=
  propLogic92 _ _ _ Shared01.fact752 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact25 : ¬(FirstCountableTopology (sp25)) :=
  propLogic91 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact26 : ¬(FirstCountableTopology (sp5)) :=
  propLogic91 _ _ _ fact25 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact27 : ¬(SecondCountableTopology (sp25)) :=
  propLogic91 _ _ _ Shared03.fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact28 : ¬(SecondCountableTopology (sp5)) :=
  propLogic91 _ _ _ fact27 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact29 : ¬(BaireSpace (sp5)) :=
  propLogic92 _ _ _ Shared03.fact770 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact30 : T0Space (sp25) :=
  propLogic90 _ _ _ Shared03.fact328 Shared03.fact482 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact31 : T0Space (sp5) :=
  propLogic90 _ _ _ Shared03.fact794 fact30 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp25)))
private theorem fact32 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic41 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.RealScottSpace := by
  have h69 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition34 : Nonempty (sp5) := by
  have h70 : Nonempty TopologyByExample.RealScottSpace := condition33
  let : Nonempty TopologyByExample.RealScottSpace := h70
  have h68 : Nonempty (sp5) := inferInstance
  exact h68
private theorem fact35 : ¬(T1Space (sp1)) :=
  have _h71 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp5)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h74 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp5)))
private theorem fact37 : ¬(T2Space (sp1)) :=
  have _h77 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp5)))
private theorem fact38 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic41 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp5)))
private theorem fact39 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic41 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp5)))
private theorem fact40 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic41 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp5)))
private theorem fact41 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic41 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp5)))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic41 _ _ fact9 («conditional_rule.open-extension-scott» (X := (sp5)))
private theorem fact43 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic41 _ _ fact10 («conditional_rule.open-extension-b-space» (X := (sp5)))
private theorem fact44 : TopologyByExample.CSpace (sp1) :=
  propLogic42 _ _ fact12 («conditional_rule.open-extension-c-space» (X := (sp5)))
private theorem fact45 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic42 _ _ fact14 («conditional_rule.open-extension-core-compact» (X := (sp5)))
private theorem fact46 : CompactSpace (sp1) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp5)))
private theorem fact47 : LocallyCompactSpace (sp1) :=
  propLogic42 _ _ fact17 («conditional_rule.open-extension-locally-compact» (X := (sp5)))
private theorem fact48 : ¬(PrespectralSpace (sp1)) :=
  propLogic41 _ _ fact18 («conditional_rule.open-extension-compact-open-basis» (X := (sp5)))
private theorem fact49 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic41 _ _ fact20 («conditional_rule.open-extension-coherent» (X := (sp5)))
private theorem fact50 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic41 _ _ fact21 («conditional_rule.open-extension-noetherian» (X := (sp5)))
private theorem fact51 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h106 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact52 : ¬(Finite (sp1)) :=
  propLogic41 _ _ fact23 («conditional_rule.open-extension-finite» (X := (sp5)))
private theorem fact53 : ¬(Countable (sp1)) :=
  propLogic41 _ _ fact24 («conditional_rule.open-extension-countable» (X := (sp5)))
private theorem fact54 : ¬(FirstCountableTopology (sp1)) :=
  propLogic41 _ _ fact26 («conditional_rule.open-extension-first-countable» (X := (sp5)))
private theorem fact55 : ¬(SecondCountableTopology (sp1)) :=
  propLogic41 _ _ fact28 («conditional_rule.open-extension-second-countable» (X := (sp5)))
private theorem fact56 : ¬(BaireSpace (sp1)) :=
  propLogic41 _ _ fact29 («conditional_rule.open-extension-baire» (X := (sp5)))
private theorem fact57 : T0Space (sp1) :=
  propLogic42 _ _ fact31 («conditional_rule.open-extension-t0» (X := (sp5)))
private theorem fact58 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact654 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact59 : ¬(T1Space (sp16)) :=
  propLogic59 _ _ _ Shared01.fact657 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact60 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact61 : ¬(T2Space (sp16)) :=
  propLogic59 _ _ _ Shared01.fact659 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact62 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact640 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact63 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact660 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact64 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact653 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic59 _ _ _ Shared01.fact622 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact648 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact623 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact68 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact626 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic69 _ _ _ Shared03.fact726 Shared01.fact637 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : ¬(CompactSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact714 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact71 : LocallyCompactSpace (sp16) :=
  propLogic69 _ _ _ Shared03.fact731 Shared01.fact646 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact72 : PrespectralSpace (sp16) :=
  propLogic69 _ _ _ Shared03.fact724 Shared01.fact633 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact73 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact732 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact75 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact663 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact76 : ¬(Finite (sp16)) :=
  propLogic59 _ _ _ Shared01.fact642 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact77 : ¬(Countable (sp16)) :=
  propLogic59 _ _ _ Shared01.fact638 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact78 : ¬(FirstCountableTopology (sp16)) :=
  propLogic59 _ _ _ Shared01.fact643 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact79 : ¬(SecondCountableTopology (sp16)) :=
  propLogic59 _ _ _ Shared01.fact649 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact80 : ¬(BaireSpace (sp16)) :=
  propLogic59 _ _ _ Shared01.fact625 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact81 : T0Space (sp16) :=
  propLogic69 _ _ _ Shared03.fact734 Shared01.fact655 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact82 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact539 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : ¬(T1Space (sp21)) :=
  propLogic48 _ _ _ Shared01.fact542 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact533 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(T2Space (sp21)) :=
  propLogic48 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : TopologyByExample.DSpace (sp21) :=
  propLogic67 _ _ _ Shared01.fact530 Shared03.fact728 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact544 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact88 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact538 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact89 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic48 _ _ _ Shared01.fact518 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact90 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact535 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact91 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact519 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact521 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact93 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic67 _ _ _ Shared01.fact526 Shared03.fact726 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact94 : ¬(CompactSpace (sp21)) :=
  propLogic51 _ _ _ Shared03.fact714 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact95 : LocallyCompactSpace (sp21) :=
  propLogic67 _ _ _ Shared01.fact534 Shared03.fact731 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact96 : PrespectralSpace (sp21) :=
  propLogic67 _ _ _ Shared01.fact525 Shared03.fact724 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact97 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic51 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact98 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic51 _ _ _ Shared03.fact732 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact99 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact545 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact100 : ¬(Finite (sp21)) :=
  propLogic48 _ _ _ Shared01.fact531 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact101 : ¬(Countable (sp21)) :=
  propLogic48 _ _ _ Shared01.fact528 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact102 : ¬(FirstCountableTopology (sp21)) :=
  propLogic48 _ _ _ Shared01.fact532 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact103 : ¬(SecondCountableTopology (sp21)) :=
  propLogic48 _ _ _ Shared01.fact537 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact104 : ¬(BaireSpace (sp21)) :=
  propLogic48 _ _ _ Shared01.fact520 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact105 : T0Space (sp21) :=
  propLogic67 _ _ _ Shared01.fact540 Shared03.fact734 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact106 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact1025 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic91 _ _ _ fact106 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact108 : ¬(T1Space (sp6)) :=
  propLogic59 _ _ _ Shared02.fact567 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(T1Space (sp3)) :=
  propLogic91 _ _ _ fact108 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact556 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic91 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact112 : ¬(T2Space (sp6)) :=
  propLogic59 _ _ _ Shared02.fact569 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(T2Space (sp3)) :=
  propLogic91 _ _ _ fact112 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact547 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic91 _ _ _ fact114 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact570 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic91 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact562 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic91 _ _ _ fact118 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic61 _ _ _ Shared02.fact975 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic91 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact558 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic91 _ _ _ fact122 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact124 : TopologyByExample.BSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact1038 Shared02.fact528 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : TopologyByExample.BSpace (sp3) :=
  propLogic90 _ _ _ Shared03.fact936 fact124 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact126 : TopologyByExample.CSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact987 Shared02.fact532 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : TopologyByExample.CSpace (sp3) :=
  propLogic90 _ _ _ Shared03.fact937 fact126 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact1000 Shared02.fact542 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic90 _ _ _ Shared03.fact916 fact128 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact130 : ¬(CompactSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact131 : LocallyCompactSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact1012 Shared02.fact557 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : LocallyCompactSpace (sp3) :=
  propLogic90 _ _ _ Shared03.fact915 fact131 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact133 : PrespectralSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact1044 Shared02.fact539 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : PrespectralSpace (sp3) :=
  propLogic90 _ _ _ Shared02.fact89 fact133 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact135 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact989 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic91 _ _ _ fact135 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact137 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact138 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact577 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic91 _ _ _ fact138 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact140 : ¬(Finite (sp3)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact141 : ¬(Countable (sp3)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact142 : ¬(FirstCountableTopology (sp6)) :=
  propLogic61 _ _ _ Shared02.fact1008 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(FirstCountableTopology (sp3)) :=
  propLogic91 _ _ _ fact142 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact144 : ¬(SecondCountableTopology (sp3)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact145 : ¬(BaireSpace (sp6)) :=
  propLogic59 _ _ _ Shared02.fact530 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : ¬(BaireSpace (sp3)) :=
  propLogic91 _ _ _ fact145 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact147 : T0Space (sp6) :=
  propLogic69 _ _ _ Shared02.fact1028 Shared02.fact565 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : T0Space (sp3) :=
  propLogic90 _ _ _ Shared03.fact951 fact147 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp6)))
private theorem fact149 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1053 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact150 : ¬(T1Space (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1055 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1049 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact152 : ¬(T2Space (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1056 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact153 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1047 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact154 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1057 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact155 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1052 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact156 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1037 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact157 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic90 _ _ _ Shared03.fact941 Shared02.fact1051 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact158 : TopologyByExample.BSpace (sp18) :=
  propLogic90 _ _ _ Shared03.fact936 Shared02.fact1039 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact159 : TopologyByExample.CSpace (sp18) :=
  propLogic90 _ _ _ Shared03.fact937 Shared02.fact1041 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact160 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic90 _ _ _ Shared03.fact916 Shared02.fact1046 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact161 : ¬(CompactSpace (sp18)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact162 : LocallyCompactSpace (sp18) :=
  propLogic90 _ _ _ Shared03.fact915 Shared02.fact1050 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact163 : PrespectralSpace (sp18) :=
  propLogic90 _ _ _ Shared02.fact89 Shared02.fact1045 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact164 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1042 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact165 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact166 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1058 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact167 : ¬(Finite (sp18)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact168 : ¬(Countable (sp18)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact169 : ¬(FirstCountableTopology (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1048 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact170 : ¬(SecondCountableTopology (sp18)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact171 : ¬(BaireSpace (sp18)) :=
  propLogic91 _ _ _ Shared02.fact1040 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact172 : T0Space (sp18) :=
  propLogic90 _ _ _ Shared03.fact951 Shared02.fact1054 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))
private theorem fact173 : CompactSpace (sp6) :=
  propLogic69 _ _ _ Shared02.fact995 Shared02.fact537 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic61 _ _ _ Shared02.fact1014 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact175 : ¬(Finite (sp6)) :=
  propLogic59 _ _ _ Shared02.fact550 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact176 : ¬(Countable (sp6)) :=
  propLogic59 _ _ _ Shared02.fact545 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact177 : ¬(SecondCountableTopology (sp6)) :=
  propLogic59 _ _ _ Shared02.fact560 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact178 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact179 : ¬(T1Space (sp23)) :=
  propLogic91 _ _ _ Shared03.fact483 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact180 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact476 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact181 : ¬(T2Space (sp23)) :=
  propLogic91 _ _ _ Shared03.fact484 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact182 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact183 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact184 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact185 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic91 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact186 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact187 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic92 _ _ _ Shared01.fact755 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact188 : TopologyByExample.CSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact778 Shared03.fact467 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact189 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact780 Shared03.fact471 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact190 : ¬(CompactSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact774 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact191 : LocallyCompactSpace (sp23) :=
  propLogic90 _ _ _ Shared03.fact779 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact192 : ¬(PrespectralSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact776 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic90 _ _ _ Shared01.fact758 Shared03.fact469 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic92 _ _ _ Shared01.fact767 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact195 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic91 _ _ _ Shared03.fact486 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact196 : ¬(Finite (sp23)) :=
  propLogic91 _ _ _ Shared03.fact474 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact197 : ¬(Countable (sp23)) :=
  propLogic91 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact198 : ¬(FirstCountableTopology (sp23)) :=
  propLogic91 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact199 : ¬(SecondCountableTopology (sp23)) :=
  propLogic91 _ _ _ Shared03.fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact200 : ¬(BaireSpace (sp23)) :=
  propLogic92 _ _ _ Shared03.fact770 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact201 : T0Space (sp23) :=
  propLogic90 _ _ _ Shared03.fact794 Shared03.fact482 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp47)))
private theorem fact202 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic41 _ _ fact178 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty (sp23) := by
  have h412 : Nonempty TopologyByExample.RealScottSpace := condition33
  let : Nonempty TopologyByExample.RealScottSpace := h412
  have h411 : Nonempty (sp23) := inferInstance
  exact h411
private theorem fact204 : ¬(T1Space (sp9)) :=
  have _h413 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact205 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h416 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact206 : ¬(T2Space (sp9)) :=
  have _h419 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact207 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic41 _ _ fact182 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact208 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic41 _ _ fact183 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact209 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic41 _ _ fact184 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact210 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic41 _ _ fact185 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic41 _ _ fact186 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic41 _ _ fact187 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact213 : TopologyByExample.CSpace (sp9) :=
  propLogic42 _ _ fact188 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact214 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic42 _ _ fact189 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact215 : CompactSpace (sp9) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact216 : LocallyCompactSpace (sp9) :=
  propLogic42 _ _ fact191 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact217 : ¬(PrespectralSpace (sp9)) :=
  propLogic41 _ _ fact192 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact218 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic42 _ _ fact193 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ fact194 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h448 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact221 : ¬(Finite (sp9)) :=
  propLogic41 _ _ fact196 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact222 : ¬(Countable (sp9)) :=
  propLogic41 _ _ fact197 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact223 : ¬(FirstCountableTopology (sp9)) :=
  propLogic41 _ _ fact198 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact224 : ¬(SecondCountableTopology (sp9)) :=
  propLogic41 _ _ fact199 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact225 : ¬(BaireSpace (sp9)) :=
  propLogic41 _ _ fact200 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact226 : T0Space (sp9) :=
  propLogic42 _ _ fact201 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact228 : ¬(T1Space (sp43)) :=
  propLogic91 _ _ _ Shared01.fact657 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact230 : ¬(T2Space (sp43)) :=
  propLogic91 _ _ _ Shared01.fact659 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact231 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact640 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact232 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact660 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact233 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact653 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact234 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact235 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact236 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact237 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact238 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic90 _ _ _ Shared03.fact725 Shared01.fact637 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact239 : ¬(CompactSpace (sp43)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact240 : LocallyCompactSpace (sp43) :=
  propLogic90 _ _ _ Shared03.fact722 Shared01.fact646 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact241 : PrespectralSpace (sp43) :=
  propLogic90 _ _ _ Shared03.fact723 Shared01.fact633 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact242 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic90 _ _ _ Shared00.fact202 Shared01.fact629 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact663 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact245 : ¬(Finite (sp43)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact246 : ¬(Countable (sp43)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact247 : ¬(FirstCountableTopology (sp43)) :=
  propLogic91 _ _ _ Shared01.fact643 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact248 : ¬(SecondCountableTopology (sp43)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact249 : ¬(BaireSpace (sp43)) :=
  propLogic91 _ _ _ Shared01.fact625 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact250 : T0Space (sp43) :=
  propLogic90 _ _ _ Shared03.fact733 Shared01.fact655 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact251 : TopologyByExample.TDSpace (sp50) :=
  propLogic90 _ _ _ Shared00.fact196 Shared02.fact648 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact252 : ¬(T1Space (sp50)) :=
  propLogic91 _ _ _ Shared02.fact651 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact253 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact641 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(T2Space (sp50)) :=
  propLogic91 _ _ _ Shared02.fact653 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact255 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact654 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact257 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact647 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact262 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic90 _ _ _ Shared03.fact725 Shared02.fact630 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(CompactSpace (sp50)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : LocallyCompactSpace (sp50) :=
  propLogic90 _ _ _ Shared03.fact722 Shared02.fact642 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : PrespectralSpace (sp50) :=
  propLogic90 _ _ _ Shared03.fact723 Shared02.fact627 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic90 _ _ _ Shared00.fact202 Shared02.fact623 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact657 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(Finite (sp50)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact270 : ¬(Countable (sp50)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(FirstCountableTopology (sp50)) :=
  propLogic91 _ _ _ Shared02.fact639 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact272 : ¬(SecondCountableTopology (sp50)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(BaireSpace (sp50)) :=
  propLogic91 _ _ _ Shared02.fact619 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact274 : T0Space (sp50) :=
  propLogic90 _ _ _ Shared03.fact733 Shared02.fact650 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact539 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact276 : ¬(T1Space (sp49)) :=
  propLogic91 _ _ _ Shared01.fact542 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact533 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact278 : ¬(T2Space (sp49)) :=
  propLogic91 _ _ _ Shared01.fact543 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact279 : TopologyByExample.DSpace (sp49) :=
  propLogic90 _ _ _ Shared03.fact727 Shared01.fact530 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact280 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact544 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact281 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact538 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact282 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact283 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact286 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic90 _ _ _ Shared03.fact725 Shared01.fact526 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact287 : ¬(CompactSpace (sp49)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact288 : LocallyCompactSpace (sp49) :=
  propLogic90 _ _ _ Shared03.fact722 Shared01.fact534 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact289 : PrespectralSpace (sp49) :=
  propLogic90 _ _ _ Shared03.fact723 Shared01.fact525 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact290 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic90 _ _ _ Shared00.fact202 Shared01.fact523 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact293 : ¬(Finite (sp49)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact294 : ¬(Countable (sp49)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact295 : ¬(FirstCountableTopology (sp49)) :=
  propLogic91 _ _ _ Shared01.fact532 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact296 : ¬(SecondCountableTopology (sp49)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact297 : ¬(BaireSpace (sp49)) :=
  propLogic91 _ _ _ Shared01.fact520 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact298 : T0Space (sp49) :=
  propLogic90 _ _ _ Shared03.fact733 Shared01.fact540 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact299 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic91 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact300 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic91 _ _ _ fact299 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact301 : ¬(T1Space (sp24)) :=
  propLogic92 _ _ _ Shared03.fact896 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact302 : ¬(T1Space (sp13)) :=
  propLogic91 _ _ _ fact301 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact304 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic91 _ _ _ fact303 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact305 : ¬(T2Space (sp24)) :=
  propLogic92 _ _ _ Shared03.fact898 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact306 : ¬(T2Space (sp13)) :=
  propLogic91 _ _ _ fact305 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact307 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact557 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact308 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic91 _ _ _ fact307 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact309 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact310 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic91 _ _ _ fact309 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact311 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact891 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact312 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic91 _ _ _ fact311 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact313 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic91 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact314 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic91 _ _ _ fact313 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact315 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic91 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic91 _ _ _ fact315 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact317 : TopologyByExample.BSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact43 Shared03.fact281 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact318 : TopologyByExample.BSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact1044 fact317 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact319 : TopologyByExample.BSpace (sp13) :=
  propLogic90 _ _ _ Shared03.fact936 fact318 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact320 : TopologyByExample.CSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact1048 Shared03.fact467 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact321 : TopologyByExample.CSpace (sp13) :=
  propLogic90 _ _ _ Shared03.fact937 fact320 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact322 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact553 Shared03.fact471 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic90 _ _ _ Shared03.fact916 fact322 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact324 : ¬(CompactSpace (sp13)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact325 : LocallyCompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact552 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact326 : LocallyCompactSpace (sp13) :=
  propLogic90 _ _ _ Shared03.fact915 fact325 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact327 : PrespectralSpace (sp47) :=
  propLogic24 _ _ _ Shared03.fact49 Shared03.fact291 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact328 : PrespectralSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact547 fact327 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact329 : PrespectralSpace (sp13) :=
  propLogic90 _ _ _ Shared02.fact89 fact328 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact330 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact1051 Shared03.fact469 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact331 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic90 _ _ _ Shared02.fact86 fact330 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact902 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact334 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic91 _ _ _ fact333 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact335 : ¬(Finite (sp13)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact336 : ¬(Countable (sp13)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact337 : ¬(FirstCountableTopology (sp24)) :=
  propLogic91 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact338 : ¬(FirstCountableTopology (sp13)) :=
  propLogic91 _ _ _ fact337 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact339 : ¬(SecondCountableTopology (sp13)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact340 : ¬(BaireSpace (sp24)) :=
  propLogic92 _ _ _ Shared03.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact341 : ¬(BaireSpace (sp13)) :=
  propLogic91 _ _ _ fact340 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact342 : T0Space (sp24) :=
  propLogic90 _ _ _ Shared03.fact570 Shared03.fact482 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact343 : T0Space (sp13) :=
  propLogic90 _ _ _ Shared03.fact951 fact342 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp24)))
private theorem fact344 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic51 _ _ _ Shared03.fact298 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact345 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic91 _ _ _ fact344 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact346 : ¬(T1Space (sp58)) :=
  propLogic48 _ _ _ Shared03.fact896 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact347 : ¬(T1Space (sp37)) :=
  propLogic91 _ _ _ fact346 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact348 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic91 _ _ _ fact348 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact350 : ¬(T2Space (sp58)) :=
  propLogic48 _ _ _ Shared03.fact898 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact351 : ¬(T2Space (sp37)) :=
  propLogic91 _ _ _ fact350 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact557 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact353 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic91 _ _ _ fact352 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact354 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact355 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic91 _ _ _ fact354 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact356 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact891 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact357 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic91 _ _ _ fact356 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact358 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic51 _ _ _ Shared03.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact359 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic91 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact360 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact971 Shared03.fact296 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact361 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic90 _ _ _ Shared03.fact941 fact360 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact362 : TopologyByExample.BSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact1044 Shared03.fact281 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact363 : TopologyByExample.BSpace (sp37) :=
  propLogic90 _ _ _ Shared03.fact936 fact362 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact364 : TopologyByExample.CSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact1048 Shared03.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact365 : TopologyByExample.CSpace (sp37) :=
  propLogic90 _ _ _ Shared03.fact937 fact364 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact366 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact553 Shared03.fact292 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact367 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic90 _ _ _ Shared03.fact916 fact366 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact368 : ¬(CompactSpace (sp37)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact369 : LocallyCompactSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact552 Shared03.fact283 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact370 : LocallyCompactSpace (sp37) :=
  propLogic90 _ _ _ Shared03.fact915 fact369 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact371 : PrespectralSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact547 Shared03.fact291 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact372 : PrespectralSpace (sp37) :=
  propLogic90 _ _ _ Shared02.fact89 fact371 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact373 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact1051 Shared03.fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact374 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic90 _ _ _ Shared02.fact86 fact373 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact375 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact376 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact902 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic91 _ _ _ fact376 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact378 : ¬(Finite (sp37)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact379 : ¬(Countable (sp37)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact380 : ¬(FirstCountableTopology (sp58)) :=
  propLogic51 _ _ _ Shared03.fact279 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact381 : ¬(FirstCountableTopology (sp37)) :=
  propLogic91 _ _ _ fact380 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact382 : ¬(SecondCountableTopology (sp37)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact383 : ¬(BaireSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact384 : ¬(BaireSpace (sp37)) :=
  propLogic91 _ _ _ fact383 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact385 : T0Space (sp58) :=
  propLogic67 _ _ _ Shared03.fact570 Shared03.fact299 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact386 : T0Space (sp37) :=
  propLogic90 _ _ _ Shared03.fact951 fact385 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact387 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic91 _ _ _ fact299 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact388 : ¬(T1Space (sp2)) :=
  propLogic92 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact389 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact390 : ¬(T2Space (sp2)) :=
  propLogic92 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact391 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic91 _ _ _ fact307 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact392 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic91 _ _ _ fact309 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact393 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic91 _ _ _ fact311 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact394 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic91 _ _ _ fact313 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic91 _ _ _ fact315 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact396 : TopologyByExample.BSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact77 fact318 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact397 : TopologyByExample.CSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact87 fact320 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact398 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact100 fact322 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact399 : CompactSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact544 Shared03.fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact400 : CompactSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact91 fact399 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact401 : LocallyCompactSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact116 fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact402 : PrespectralSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact95 fact328 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact403 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic90 _ _ _ Shared03.fact88 fact330 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact404 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact405 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic92 _ _ _ Shared03.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact406 : ¬(Finite (sp2)) :=
  propLogic92 _ _ _ Shared03.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact407 : ¬(Countable (sp2)) :=
  propLogic92 _ _ _ Shared03.fact102 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact408 : ¬(FirstCountableTopology (sp2)) :=
  propLogic91 _ _ _ fact337 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact409 : ¬(SecondCountableTopology (sp2)) :=
  propLogic92 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact410 : ¬(BaireSpace (sp2)) :=
  propLogic91 _ _ _ fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact411 : T0Space (sp2) :=
  propLogic90 _ _ _ Shared03.fact134 fact342 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp24)))
private theorem fact412 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic91 _ _ _ fact344 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact413 : ¬(T1Space (sp17)) :=
  propLogic92 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact414 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic92 _ _ _ Shared03.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact415 : ¬(T2Space (sp17)) :=
  propLogic92 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact416 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic91 _ _ _ fact352 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact417 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic91 _ _ _ fact354 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact418 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic91 _ _ _ fact356 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact419 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic91 _ _ _ fact358 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact420 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact120 fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact421 : TopologyByExample.BSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact77 fact362 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact422 : TopologyByExample.CSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact87 fact364 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact423 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact100 fact366 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact424 : CompactSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact544 Shared03.fact290 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact425 : CompactSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact91 fact424 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact426 : LocallyCompactSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact116 fact369 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact427 : PrespectralSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact95 fact371 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact428 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic90 _ _ _ Shared03.fact88 fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact429 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic92 _ _ _ Shared03.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact430 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic92 _ _ _ Shared03.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact431 : ¬(Finite (sp17)) :=
  propLogic92 _ _ _ Shared03.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact432 : ¬(Countable (sp17)) :=
  propLogic92 _ _ _ Shared03.fact102 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact433 : ¬(FirstCountableTopology (sp17)) :=
  propLogic91 _ _ _ fact380 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact434 : ¬(SecondCountableTopology (sp17)) :=
  propLogic92 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact435 : ¬(BaireSpace (sp17)) :=
  propLogic91 _ _ _ fact383 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact436 : T0Space (sp17) :=
  propLogic90 _ _ _ Shared03.fact134 fact385 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact437 : TopologicalSpace.NoetherianSpace (sp24) :=
  propLogic90 _ _ _ Shared03.fact540 Shared03.fact468 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact438 : ¬(Finite (sp24)) :=
  propLogic92 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact439 : ¬(Countable (sp24)) :=
  propLogic91 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact440 : ¬(SecondCountableTopology (sp24)) :=
  propLogic91 _ _ _ Shared03.fact479 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact441 : TopologicalSpace.NoetherianSpace (sp58) :=
  propLogic67 _ _ _ Shared03.fact540 Shared03.fact288 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact442 : ¬(Finite (sp58)) :=
  propLogic48 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact443 : ¬(Countable (sp58)) :=
  propLogic51 _ _ _ Shared03.fact293 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact444 : ¬(SecondCountableTopology (sp58)) :=
  propLogic51 _ _ _ Shared03.fact297 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact445 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1055 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact446 : ¬(T1Space (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1058 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact447 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1042 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact448 : ¬(T2Space (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1059 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact449 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1039 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact450 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1060 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact451 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1053 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact452 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact453 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact454 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact455 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact456 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic90 _ _ _ Shared03.fact725 Shared00.fact1035 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact457 : ¬(CompactSpace (sp19)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact458 : LocallyCompactSpace (sp19) :=
  propLogic90 _ _ _ Shared03.fact722 Shared00.fact1044 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact459 : PrespectralSpace (sp19) :=
  propLogic90 _ _ _ Shared03.fact723 Shared00.fact1033 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1028 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact461 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact462 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1063 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact463 : ¬(Finite (sp19)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact464 : ¬(Countable (sp19)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact465 : FirstCountableTopology (sp19) :=
  propLogic90 _ _ _ Shared03.fact729 Shared00.fact1041 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact466 : ¬(SecondCountableTopology (sp19)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact467 : ¬(BaireSpace (sp19)) :=
  propLogic91 _ _ _ Shared00.fact1023 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact468 : T0Space (sp19) :=
  propLogic90 _ _ _ Shared03.fact733 Shared00.fact1057 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact469 : TopologyByExample.TDSpace (sp35) :=
  propLogic90 _ _ _ Shared00.fact196 Shared02.fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(T1Space (sp35)) :=
  propLogic91 _ _ _ Shared02.fact520 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : ¬(T2Space (sp35)) :=
  propLogic91 _ _ _ Shared02.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact506 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact474 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact476 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact479 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic90 _ _ _ Shared03.fact725 Shared02.fact503 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact481 : ¬(CompactSpace (sp35)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : LocallyCompactSpace (sp35) :=
  propLogic90 _ _ _ Shared03.fact722 Shared02.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : PrespectralSpace (sp35) :=
  propLogic90 _ _ _ Shared03.fact723 Shared02.fact502 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact500 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact485 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact524 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(Finite (sp35)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : ¬(Countable (sp35)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : FirstCountableTopology (sp35) :=
  propLogic90 _ _ _ Shared03.fact729 Shared02.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact490 : ¬(SecondCountableTopology (sp35)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : ¬(BaireSpace (sp35)) :=
  propLogic91 _ _ _ Shared02.fact498 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact492 : T0Space (sp35) :=
  propLogic90 _ _ _ Shared03.fact733 Shared02.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : TopologyByExample.TDSpace (sp41) :=
  propLogic90 _ _ _ Shared00.fact196 Shared03.fact600 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : ¬(T1Space (sp41)) :=
  propLogic91 _ _ _ Shared03.fact603 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact593 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : ¬(T2Space (sp41)) :=
  propLogic91 _ _ _ Shared03.fact605 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : TopologyByExample.DSpace (sp41) :=
  propLogic90 _ _ _ Shared03.fact727 Shared03.fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact606 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact599 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact500 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact501 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic90 _ _ _ Shared03.fact725 Shared03.fact583 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(CompactSpace (sp41)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : LocallyCompactSpace (sp41) :=
  propLogic90 _ _ _ Shared03.fact722 Shared03.fact594 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : PrespectralSpace (sp41) :=
  propLogic90 _ _ _ Shared03.fact723 Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact580 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact609 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(Finite (sp41)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(Countable (sp41)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : FirstCountableTopology (sp41) :=
  propLogic90 _ _ _ Shared03.fact729 Shared03.fact591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(SecondCountableTopology (sp41)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(BaireSpace (sp41)) :=
  propLogic91 _ _ _ Shared03.fact578 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : T0Space (sp41) :=
  propLogic90 _ _ _ Shared03.fact733 Shared03.fact601 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic41 _ _ fact445 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition518 : Nonempty TopologyByExample.OmegaOne := by
  have h1046 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1046
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition519 : Nonempty (sp19) := by
  have h1047 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h1047
  have h1045 : Nonempty (sp19) := inferInstance
  exact h1045
private theorem fact520 : ¬(T1Space (sp4)) :=
  have _h1048 : Nonempty (sp19) := condition519
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact521 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1051 : Nonempty (sp19) := condition519
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact522 : ¬(T2Space (sp4)) :=
  have _h1054 : Nonempty (sp19) := condition519
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact523 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic41 _ _ fact449 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact524 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic41 _ _ fact450 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact525 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic41 _ _ fact451 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact526 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic41 _ _ fact452 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact527 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic41 _ _ fact453 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact528 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic41 _ _ fact454 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact529 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic41 _ _ fact455 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact530 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic42 _ _ fact456 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact531 : CompactSpace (sp4) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact532 : LocallyCompactSpace (sp4) :=
  propLogic42 _ _ fact458 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact533 : PrespectralSpace (sp4) :=
  propLogic42 _ _ fact459 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact534 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic41 _ _ fact460 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact535 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic41 _ _ fact461 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact536 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1083 : Nonempty (sp19) := condition519
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact537 : ¬(Finite (sp4)) :=
  propLogic41 _ _ fact463 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact538 : ¬(Countable (sp4)) :=
  propLogic41 _ _ fact464 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact539 : FirstCountableTopology (sp4) :=
  propLogic42 _ _ fact465 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact540 : ¬(SecondCountableTopology (sp4)) :=
  propLogic41 _ _ fact466 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact541 : ¬(BaireSpace (sp4)) :=
  propLogic41 _ _ fact467 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact542 : T0Space (sp4) :=
  propLogic42 _ _ fact468 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact543 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact909 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact544 : ¬(T1Space (sp39)) :=
  propLogic91 _ _ _ Shared01.fact912 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact545 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact900 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact546 : ¬(T2Space (sp39)) :=
  propLogic91 _ _ _ Shared01.fact914 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact547 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact895 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact548 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact915 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact549 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact908 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact550 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact551 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact552 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact553 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact554 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic90 _ _ _ Shared03.fact725 Shared01.fact892 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact555 : ¬(CompactSpace (sp39)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact556 : LocallyCompactSpace (sp39) :=
  propLogic90 _ _ _ Shared03.fact722 Shared01.fact901 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact557 : PrespectralSpace (sp39) :=
  propLogic90 _ _ _ Shared03.fact723 Shared01.fact891 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact558 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic90 _ _ _ Shared00.fact202 Shared01.fact888 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact559 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact918 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact561 : ¬(Finite (sp39)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact562 : ¬(Countable (sp39)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact563 : FirstCountableTopology (sp39) :=
  propLogic90 _ _ _ Shared03.fact729 Shared01.fact897 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(SecondCountableTopology (sp39)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact565 : ¬(BaireSpace (sp39)) :=
  propLogic91 _ _ _ Shared01.fact884 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact566 : T0Space (sp39) :=
  propLogic90 _ _ _ Shared03.fact733 Shared01.fact910 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact567 : TopologyByExample.TDSpace (sp64) :=
  propLogic69 _ _ _ Shared00.fact196 Shared03.fact571 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(T1Space (sp64)) :=
  propLogic59 _ _ _ Shared03.fact896 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact884 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : ¬(T2Space (sp64)) :=
  propLogic59 _ _ _ Shared03.fact898 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact571 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact557 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact890 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact891 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic61 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact578 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic69 _ _ _ Shared03.fact725 Shared03.fact553 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact579 : ¬(CompactSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : LocallyCompactSpace (sp64) :=
  propLogic69 _ _ _ Shared03.fact722 Shared03.fact552 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact581 : PrespectralSpace (sp64) :=
  propLogic69 _ _ _ Shared03.fact723 Shared03.fact547 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic69 _ _ _ Shared00.fact202 Shared03.fact1051 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact902 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : ¬(Finite (sp64)) :=
  propLogic59 _ _ _ Shared03.fact883 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(Countable (sp64)) :=
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : FirstCountableTopology (sp64) :=
  propLogic69 _ _ _ Shared03.fact729 Shared03.fact561 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : ¬(SecondCountableTopology (sp64)) :=
  propLogic61 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact589 : ¬(BaireSpace (sp64)) :=
  propLogic59 _ _ _ Shared03.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : T0Space (sp64) :=
  propLogic69 _ _ _ Shared03.fact733 Shared03.fact570 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact598 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(T1Space (sp48)) :=
  propLogic91 _ _ _ Shared02.fact601 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact593 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(T2Space (sp48)) :=
  propLogic91 _ _ _ Shared02.fact603 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : TopologyByExample.DSpace (sp48) :=
  propLogic90 _ _ _ Shared03.fact727 Shared02.fact589 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact597 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic90 _ _ _ Shared03.fact725 Shared02.fact587 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(CompactSpace (sp48)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : LocallyCompactSpace (sp48) :=
  propLogic90 _ _ _ Shared03.fact722 Shared02.fact594 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : PrespectralSpace (sp48) :=
  propLogic90 _ _ _ Shared03.fact723 Shared02.fact586 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic90 _ _ _ Shared00.fact202 Shared02.fact583 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact607 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(Finite (sp48)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(Countable (sp48)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : FirstCountableTopology (sp48) :=
  propLogic90 _ _ _ Shared03.fact729 Shared02.fact591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(SecondCountableTopology (sp48)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(BaireSpace (sp48)) :=
  propLogic91 _ _ _ Shared02.fact580 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : T0Space (sp48) :=
  propLogic90 _ _ _ Shared03.fact733 Shared02.fact599 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : TopologyByExample.TDSpace (sp53) :=
  propLogic67 _ _ _ Shared00.fact196 Shared02.fact285 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact616 : ¬(T1Space (sp53)) :=
  propLogic51 _ _ _ Shared02.fact288 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact617 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact278 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact618 : ¬(T2Space (sp53)) :=
  propLogic51 _ _ _ Shared02.fact289 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact619 : TopologyByExample.DSpace (sp53) :=
  propLogic67 _ _ _ Shared03.fact727 Shared02.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact620 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact290 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact621 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact284 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact622 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic48 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact623 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic48 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact624 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact625 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact626 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic67 _ _ _ Shared03.fact725 Shared02.fact268 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact627 : ¬(CompactSpace (sp53)) :=
  propLogic48 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact628 : LocallyCompactSpace (sp53) :=
  propLogic67 _ _ _ Shared03.fact722 Shared02.fact279 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact629 : PrespectralSpace (sp53) :=
  propLogic67 _ _ _ Shared03.fact723 Shared02.fact265 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact630 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic67 _ _ _ Shared00.fact202 Shared02.fact263 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact631 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact632 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact291 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact633 : ¬(Finite (sp53)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact634 : ¬(Countable (sp53)) :=
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact635 : FirstCountableTopology (sp53) :=
  propLogic67 _ _ _ Shared03.fact729 Shared02.fact277 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact636 : ¬(SecondCountableTopology (sp53)) :=
  propLogic48 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact637 : ¬(BaireSpace (sp53)) :=
  propLogic51 _ _ _ Shared02.fact259 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact638 : T0Space (sp53) :=
  propLogic67 _ _ _ Shared03.fact733 Shared02.fact287 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact639 : TopologyByExample.TDSpace (sp67) :=
  propLogic69 _ _ _ Shared00.fact196 Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact640 : T1Space (sp67) :=
  propLogic69 _ _ _ Shared03.fact717 Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact641 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact592 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact642 : ¬(T2Space (sp67)) :=
  propLogic59 _ _ _ Shared03.fact604 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact643 : TopologyByExample.DSpace (sp67) :=
  propLogic69 _ _ _ Shared03.fact727 Shared03.fact527 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact644 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact645 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact529 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact646 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic59 _ _ _ Shared03.fact522 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact647 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact565 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact648 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact531 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact649 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact530 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact650 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic69 _ _ _ Shared03.fact725 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact651 : ¬(CompactSpace (sp67)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact652 : LocallyCompactSpace (sp67) :=
  propLogic69 _ _ _ Shared03.fact722 Shared03.fact549 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact653 : PrespectralSpace (sp67) :=
  propLogic69 _ _ _ Shared03.fact723 Shared03.fact546 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact654 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic69 _ _ _ Shared00.fact202 Shared02.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact608 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(Finite (sp67)) :=
  propLogic59 _ _ _ Shared03.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : ¬(Countable (sp67)) :=
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : FirstCountableTopology (sp67) :=
  propLogic69 _ _ _ Shared03.fact729 Shared03.fact560 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(SecondCountableTopology (sp67)) :=
  propLogic61 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(BaireSpace (sp67)) :=
  propLogic59 _ _ _ Shared03.fact536 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : T0Space (sp67) :=
  propLogic69 _ _ _ Shared03.fact733 Shared03.fact573 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic41 _ _ fact543 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition664 : Nonempty (sp39) := by
  have h1341 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h1341
  have h1340 : Nonempty (sp39) := inferInstance
  exact h1340
private theorem fact665 : ¬(T1Space (sp20)) :=
  have _h1342 : Nonempty (sp39) := condition664
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1345 : Nonempty (sp39) := condition664
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact667 : ¬(T2Space (sp20)) :=
  have _h1348 : Nonempty (sp39) := condition664
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact668 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic41 _ _ fact547 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact669 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic41 _ _ fact548 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact670 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic41 _ _ fact549 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact671 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic41 _ _ fact550 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact672 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic41 _ _ fact551 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact673 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic41 _ _ fact552 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact674 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic41 _ _ fact553 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact675 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic42 _ _ fact554 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact676 : CompactSpace (sp20) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact677 : LocallyCompactSpace (sp20) :=
  propLogic42 _ _ fact556 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact678 : PrespectralSpace (sp20) :=
  propLogic42 _ _ fact557 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact679 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic42 _ _ fact558 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact680 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic41 _ _ fact559 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1377 : Nonempty (sp39) := condition664
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact682 : ¬(Finite (sp20)) :=
  propLogic41 _ _ fact561 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact683 : ¬(Countable (sp20)) :=
  propLogic41 _ _ fact562 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact684 : FirstCountableTopology (sp20) :=
  propLogic42 _ _ fact563 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact685 : ¬(SecondCountableTopology (sp20)) :=
  propLogic41 _ _ fact564 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact686 : ¬(BaireSpace (sp20)) :=
  propLogic41 _ _ fact565 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact687 : T0Space (sp20) :=
  propLogic42 _ _ fact566 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact688 : TopologyByExample.TDSpace (sp45) :=
  propLogic42 _ _ fact567 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition689 : Nonempty (sp64) := by
  have h1395 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h1395
  have h1394 : Nonempty (sp64) := inferInstance
  exact h1394
private theorem fact690 : ¬(T1Space (sp45)) :=
  have _h1396 : Nonempty (sp64) := condition689
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact691 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1399 : Nonempty (sp64) := condition689
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact692 : ¬(T2Space (sp45)) :=
  have _h1402 : Nonempty (sp64) := condition689
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact693 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic41 _ _ fact571 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact694 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic41 _ _ fact572 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact695 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic41 _ _ fact573 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact696 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic41 _ _ fact574 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact697 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic41 _ _ fact575 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact698 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic41 _ _ fact576 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact699 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic41 _ _ fact577 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact700 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic42 _ _ fact578 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact701 : CompactSpace (sp45) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact702 : LocallyCompactSpace (sp45) :=
  propLogic42 _ _ fact580 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact703 : PrespectralSpace (sp45) :=
  propLogic42 _ _ fact581 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact704 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic42 _ _ fact582 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact705 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic41 _ _ fact583 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact706 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1431 : Nonempty (sp64) := condition689
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact707 : ¬(Finite (sp45)) :=
  propLogic41 _ _ fact585 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact708 : ¬(Countable (sp45)) :=
  propLogic41 _ _ fact586 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact709 : FirstCountableTopology (sp45) :=
  propLogic42 _ _ fact587 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact710 : ¬(SecondCountableTopology (sp45)) :=
  propLogic41 _ _ fact588 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact711 : ¬(BaireSpace (sp45)) :=
  propLogic41 _ _ fact589 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact712 : T0Space (sp45) :=
  propLogic42 _ _ fact590 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact713 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic35 _ _ Shared03.fact717 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact714 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact713 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact715 : TopologyByExample.TDSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact143 fact714 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact716 : T1Space (sp57) :=
  propLogic27 _ _ _ Shared00.fact142 fact713 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition717 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1455 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1455
  have h1456 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1455
    exact (inferInstance))
  let : Nonempty Bool := h1456
  have h1454 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1455
    let h_nonempty := h1456
    exact (inferInstance))
  exact h1454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition718 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h1458 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h1458
private theorem fact719 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h1457 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1459 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic97 _ _ _ Shared00.fact158 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact720 : ¬(T2Space (sp57)) :=
  have _h1462 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1463 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact162 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact721 : TopologyByExample.DSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact713 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact722 : TopologyByExample.DSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact155 fact721 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact723 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic34 _ _ _ _ _ _ _ _ _ _ Shared03.fact716 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact724 : TopologyByExample.SoberSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact160 fact723 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact725 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h1476 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1477 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact139 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact727 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h1480 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1481 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic65 _ _ _ _ _ Shared00.fact159 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact728 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h1484 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1485 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact138 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact729 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h1488 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1489 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact144 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact730 : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic98 _ _ _ _ Shared03.fact716 Shared03.fact719 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact731 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic31 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact732 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact731 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact733 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic24 _ _ _ fact730 fact732 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact734 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact733 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact152 fact734 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact736 : ¬(CompactSpace (sp57)) :=
  have _h1504 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1505 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact148 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact737 : LocallyCompactSpace (sp57) :=
  propLogic27 _ _ _ Shared00.fact151 fact733 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact738 : ¬(PrespectralSpace (sp57)) :=
  have _h1510 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1511 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact137 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact739 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1514 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1515 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic57 _ _ _ _ _ Shared00.fact145 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1518 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1519 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact156 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h1522 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1523 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact163 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact742 : ¬(Finite (sp57)) :=
  have _h1526 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1527 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact157 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact743 : ¬(Countable (sp57)) :=
  have _h1530 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1531 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared00.fact154 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact744 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem fact745 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact744 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem fact746 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic17 _ _ _ fact745 Shared03.fact713 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact747 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic114 _ _ _ Shared03.fact717 fact746 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact748 : ¬(FirstCountableTopology (sp57)) :=
  have _h1540 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  propLogic38 _ _ fact747 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact749 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic38 _ _ Shared00.fact219 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact750 : ¬(SecondCountableTopology (sp57)) :=
  have _h1545 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  propLogic38 _ _ fact749 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact751 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic40 _ _ _ _ _ _ _ _ _ _ Shared03.fact716 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact752 : BaireSpace (sp57) :=
  have _h1550 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition717
  have _h1551 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic64 _ _ _ _ _ _ _ Shared00.fact141 fact733 fact751 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact753 : T0Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic35 _ _ Shared03.fact733 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact754 : T0Space (sp57) :=
  propLogic27 _ _ _ Shared00.fact161 fact753 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact755 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic41 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact756 : ¬(T1Space (sp0)) :=
  have _h1560 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp5)))
private theorem fact757 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h1563 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp5)))
private theorem fact758 : ¬(T2Space (sp0)) :=
  have _h1566 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp5)))
private theorem fact759 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic41 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact760 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic41 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact761 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic41 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic94 _ _ _ fact9 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic41 _ _ fact10 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact765 : TopologyByExample.CSpace (sp0) :=
  propLogic42 _ _ fact12 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact766 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic42 _ _ fact14 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact767 : ¬(CompactSpace (sp0)) :=
  propLogic41 _ _ fact15 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact768 : LocallyCompactSpace (sp0) :=
  propLogic42 _ _ fact17 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact769 : ¬(PrespectralSpace (sp0)) :=
  propLogic41 _ _ fact18 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact770 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic41 _ _ fact20 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact771 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic41 _ _ fact21 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact772 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h1595 : Nonempty (sp5) := condition34
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp5)))
private theorem fact773 : ¬(Finite (sp0)) :=
  propLogic41 _ _ fact23 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact774 : ¬(Countable (sp0)) :=
  propLogic41 _ _ fact24 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact775 : ¬(FirstCountableTopology (sp0)) :=
  propLogic41 _ _ fact26 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact776 : ¬(SecondCountableTopology (sp0)) :=
  propLogic41 _ _ fact28 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact777 : BaireSpace (sp0) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact778 : T0Space (sp0) :=
  propLogic42 _ _ fact31 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact779 : TopologyByExample.TDSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact818 fact714 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact780 : T1Space (sp61) :=
  propLogic27 _ _ _ Shared03.fact817 fact713 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition781 : Nonempty TopologyByExample.Telophase := by
  have h1614 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1614
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1615 : Nonempty TopologyByExample.Telophase := condition781
  have _h1616 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic97 _ _ _ Shared02.fact1097 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact783 : ¬(T2Space (sp61)) :=
  have _h1619 : Nonempty TopologyByExample.Telophase := condition781
  have _h1620 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared02.fact1102 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact784 : TopologyByExample.DSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact830 fact721 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact785 : TopologyByExample.SoberSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact844 fact723 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact786 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact785 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact787 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact747 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1631 : Nonempty TopologyByExample.Telophase := condition781
  have _h1632 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact787 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ _ fact714 fact787 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact790 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1637 : Nonempty TopologyByExample.Telophase := condition781
  have _h1638 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic62 _ _ _ _ _ fact789 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact791 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic10 _ _ _ fact714 fact787 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact792 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact791 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact793 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1645 : Nonempty TopologyByExample.Telophase := condition781
  have _h1646 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact792 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact794 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1649 : Nonempty TopologyByExample.Telophase := condition781
  have _h1650 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact791 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact828 fact734 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact796 : CompactSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact824 fact731 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact797 : LocallyCompactSpace (sp61) :=
  propLogic27 _ _ _ Shared03.fact827 fact733 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact798 : ¬(PrespectralSpace (sp61)) :=
  have _h1659 : Nonempty TopologyByExample.Telophase := condition781
  have _h1660 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared03.fact809 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact799 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1663 : Nonempty TopologyByExample.Telophase := condition781
  have _h1664 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic57 _ _ _ _ _ Shared03.fact822 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic38 _ _ Shared00.fact217 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OmegaOne)))
private theorem fact801 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1669 : Nonempty TopologyByExample.Telophase := condition781
  have _h1670 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact800 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact802 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1673 : Nonempty TopologyByExample.Telophase := condition781
  have _h1674 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared02.fact1104 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact803 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ Shared00.fact215 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact804 : ¬(Finite (sp61)) :=
  have _h1679 : Nonempty TopologyByExample.Telophase := condition781
  have _h1680 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact803 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact805 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ Shared00.fact213 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact806 : ¬(Countable (sp61)) :=
  have _h1685 : Nonempty TopologyByExample.Telophase := condition781
  have _h1686 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact805 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact807 : ¬(FirstCountableTopology (sp61)) :=
  have _h1689 : Nonempty TopologyByExample.Telophase := condition781
  propLogic38 _ _ fact747 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact808 : ¬(SecondCountableTopology (sp61)) :=
  have _h1692 : Nonempty TopologyByExample.Telophase := condition781
  propLogic38 _ _ fact749 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact809 : BaireSpace (sp61) :=
  have _h1695 : Nonempty TopologyByExample.Telophase := condition781
  have _h1696 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic64 _ _ _ _ _ _ _ Shared03.fact812 fact733 fact751 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact810 : T0Space (sp61) :=
  propLogic27 _ _ _ Shared03.fact847 fact753 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact811 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact503 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact812 : ¬(T1Space (sp10)) :=
  propLogic59 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact495 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact814 : ¬(T2Space (sp10)) :=
  propLogic59 _ _ _ Shared01.fact509 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact815 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact487 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact816 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact510 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact501 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact818 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic59 _ _ _ Shared01.fact458 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact497 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact461 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact469 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact822 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic69 _ _ _ Shared03.fact726 Shared01.fact482 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact823 : ¬(CompactSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact714 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact824 : LocallyCompactSpace (sp10) :=
  propLogic69 _ _ _ Shared03.fact731 Shared01.fact496 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact825 : PrespectralSpace (sp10) :=
  propLogic69 _ _ _ Shared03.fact724 Shared01.fact477 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic61 _ _ _ Shared03.fact732 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic59 _ _ _ Shared01.fact517 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact829 : ¬(Finite (sp10)) :=
  propLogic59 _ _ _ Shared01.fact490 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact830 : ¬(Countable (sp10)) :=
  propLogic59 _ _ _ Shared01.fact485 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact831 : ¬(FirstCountableTopology (sp10)) :=
  propLogic59 _ _ _ Shared01.fact491 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact832 : ¬(SecondCountableTopology (sp10)) :=
  propLogic59 _ _ _ Shared01.fact499 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact833 : BaireSpace (sp10) :=
  propLogic69 _ _ _ Shared03.fact710 Shared01.fact468 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact834 : T0Space (sp10) :=
  propLogic69 _ _ _ Shared03.fact734 Shared01.fact505 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact835 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact662 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact836 : ¬(T1Space (sp22)) :=
  propLogic48 _ _ _ Shared03.fact666 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact837 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact838 : ¬(T2Space (sp22)) :=
  propLogic48 _ _ _ Shared03.fact668 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact839 : TopologyByExample.DSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact648 Shared03.fact728 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact840 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact669 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact841 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact660 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact842 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic48 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact843 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact658 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact844 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact845 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact629 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact846 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact641 Shared03.fact726 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact847 : ¬(CompactSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact714 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact848 : LocallyCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact655 Shared03.fact731 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact849 : PrespectralSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact637 Shared03.fact724 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact850 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact851 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic51 _ _ _ Shared03.fact732 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact852 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic48 _ _ _ Shared03.fact672 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact853 : ¬(Finite (sp22)) :=
  propLogic48 _ _ _ Shared03.fact651 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact854 : ¬(Countable (sp22)) :=
  propLogic48 _ _ _ Shared03.fact645 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact855 : ¬(FirstCountableTopology (sp22)) :=
  propLogic48 _ _ _ Shared03.fact652 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact856 : ¬(SecondCountableTopology (sp22)) :=
  propLogic48 _ _ _ Shared03.fact659 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact857 : BaireSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact628 Shared03.fact710 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact858 : T0Space (sp22) :=
  propLogic67 _ _ _ Shared03.fact664 Shared03.fact734 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact859 : TopologyByExample.TDSpace (sp42) :=
  propLogic90 _ _ _ Shared00.fact196 Shared01.fact559 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact860 : ¬(T1Space (sp42)) :=
  propLogic91 _ _ _ Shared01.fact561 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact861 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic91 _ _ _ Shared01.fact556 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact862 : ¬(T2Space (sp42)) :=
  propLogic91 _ _ _ Shared01.fact562 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact863 : TopologyByExample.DSpace (sp42) :=
  propLogic90 _ _ _ Shared03.fact727 Shared01.fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact864 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic91 _ _ _ Shared01.fact563 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact865 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic91 _ _ _ Shared01.fact558 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact866 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact867 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact868 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact869 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact870 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic90 _ _ _ Shared03.fact725 Shared01.fact552 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact871 : ¬(CompactSpace (sp42)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact872 : LocallyCompactSpace (sp42) :=
  propLogic90 _ _ _ Shared03.fact722 Shared01.fact557 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact873 : PrespectralSpace (sp42) :=
  propLogic90 _ _ _ Shared03.fact723 Shared01.fact551 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact874 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic91 _ _ _ Shared01.fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact875 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact876 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic91 _ _ _ Shared01.fact564 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact877 : ¬(Finite (sp42)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact878 : ¬(Countable (sp42)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact879 : ¬(FirstCountableTopology (sp42)) :=
  propLogic91 _ _ _ Shared01.fact555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact880 : ¬(SecondCountableTopology (sp42)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact881 : BaireSpace (sp42) :=
  propLogic90 _ _ _ Shared03.fact709 Shared01.fact548 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact882 : T0Space (sp42) :=
  propLogic90 _ _ _ Shared03.fact733 Shared01.fact560 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact883 : TopologyByExample.TDSpace (sp46) :=
  propLogic90 _ _ _ Shared00.fact196 Shared00.fact507 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact884 : T1Space (sp46) :=
  propLogic90 _ _ _ Shared03.fact717 Shared00.fact509 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact885 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic91 _ _ _ Shared00.fact501 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact886 : ¬(T2Space (sp46)) :=
  propLogic91 _ _ _ Shared00.fact510 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact887 : TopologyByExample.DSpace (sp46) :=
  propLogic90 _ _ _ Shared03.fact727 Shared00.fact498 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic91 _ _ _ Shared00.fact511 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact889 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic91 _ _ _ Shared00.fact506 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact890 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact891 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact893 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact894 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic90 _ _ _ Shared03.fact725 Shared00.fact496 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact895 : ¬(CompactSpace (sp46)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact896 : LocallyCompactSpace (sp46) :=
  propLogic90 _ _ _ Shared03.fact722 Shared00.fact502 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact897 : PrespectralSpace (sp46) :=
  propLogic90 _ _ _ Shared03.fact723 Shared00.fact495 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact898 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic91 _ _ _ Shared00.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact899 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact900 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic91 _ _ _ Shared00.fact512 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact901 : ¬(Finite (sp46)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact902 : ¬(Countable (sp46)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact903 : ¬(FirstCountableTopology (sp46)) :=
  propLogic91 _ _ _ Shared00.fact500 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact904 : ¬(SecondCountableTopology (sp46)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact905 : BaireSpace (sp46) :=
  propLogic90 _ _ _ Shared03.fact709 Shared00.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact906 : T0Space (sp46) :=
  propLogic90 _ _ _ Shared03.fact733 Shared00.fact508 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact907 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic59 _ _ _ Shared02.fact829 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact908 : ¬(T1Space (sp44)) :=
  propLogic59 _ _ _ Shared02.fact835 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic59 _ _ _ Shared02.fact825 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact910 : ¬(T2Space (sp44)) :=
  propLogic59 _ _ _ Shared02.fact837 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact911 : TopologyByExample.DSpace (sp44) :=
  propLogic69 _ _ _ Shared03.fact727 Shared02.fact821 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact912 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic69 _ _ _ Shared00.fact222 Shared02.fact838 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact913 : TopologyByExample.SoberSpace (sp44) :=
  propLogic69 _ _ _ Shared00.fact220 Shared02.fact827 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact914 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic61 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic69 _ _ _ Shared03.fact725 Shared02.fact818 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact919 : ¬(CompactSpace (sp44)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact920 : LocallyCompactSpace (sp44) :=
  propLogic69 _ _ _ Shared03.fact722 Shared02.fact826 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact921 : PrespectralSpace (sp44) :=
  propLogic69 _ _ _ Shared03.fact723 Shared02.fact816 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact922 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic59 _ _ _ Shared02.fact815 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic59 _ _ _ Shared02.fact842 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact925 : ¬(Finite (sp44)) :=
  propLogic61 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact926 : ¬(Countable (sp44)) :=
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact927 : ¬(FirstCountableTopology (sp44)) :=
  propLogic59 _ _ _ Shared02.fact823 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact928 : ¬(SecondCountableTopology (sp44)) :=
  propLogic61 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact929 : BaireSpace (sp44) :=
  propLogic69 _ _ _ Shared03.fact709 Shared02.fact814 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact930 : T0Space (sp44) :=
  propLogic69 _ _ _ Shared03.fact733 Shared02.fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact931 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact932 : ¬(T1Space (sp12)) :=
  propLogic59 _ _ _ Shared03.fact483 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact476 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact934 : ¬(T2Space (sp12)) :=
  propLogic59 _ _ _ Shared03.fact484 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact935 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact936 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact485 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic59 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact940 : TopologyByExample.BSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact572 fact317 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact941 : TopologyByExample.CSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact585 Shared03.fact467 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact593 Shared03.fact471 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact943 : ¬(CompactSpace (sp12)) :=
  propLogic61 _ _ _ Shared00.fact589 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact944 : LocallyCompactSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact605 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact945 : PrespectralSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact591 fact327 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact946 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic61 _ _ _ Shared00.fact586 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact947 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic61 _ _ _ Shared00.fact607 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact948 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic59 _ _ _ Shared03.fact486 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact949 : ¬(Finite (sp12)) :=
  propLogic59 _ _ _ Shared03.fact474 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact950 : ¬(Countable (sp12)) :=
  propLogic59 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact951 : ¬(FirstCountableTopology (sp12)) :=
  propLogic59 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact952 : ¬(SecondCountableTopology (sp12)) :=
  propLogic59 _ _ _ Shared03.fact479 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact953 : BaireSpace (sp12) :=
  propLogic69 _ _ _ Shared00.fact582 Shared03.fact466 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact954 : T0Space (sp12) :=
  propLogic69 _ _ _ Shared00.fact618 Shared03.fact482 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp47)))
private theorem fact955 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1026 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact956 : ¬(T1Space (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1030 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact957 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1011 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact958 : ¬(T2Space (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1032 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact959 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1005 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1033 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact961 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1023 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic91 _ _ _ Shared02.fact976 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact963 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact941 Shared02.fact1019 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact964 : TopologyByExample.BSpace (sp30) :=
  propLogic69 _ _ _ Shared02.fact985 Shared02.fact1038 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact965 : TopologyByExample.BSpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact936 fact964 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact966 : TopologyByExample.CSpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact937 Shared02.fact988 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact967 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact916 Shared02.fact1001 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact968 : ¬(CompactSpace (sp15)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact969 : LocallyCompactSpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact915 Shared02.fact1013 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact970 : PrespectralSpace (sp30) :=
  propLogic69 _ _ _ Shared03.fact1006 Shared02.fact1044 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact971 : PrespectralSpace (sp15) :=
  propLogic90 _ _ _ Shared02.fact89 fact970 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact972 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact990 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact973 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1036 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact975 : ¬(Finite (sp15)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact976 : ¬(Countable (sp15)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact977 : ¬(FirstCountableTopology (sp15)) :=
  propLogic91 _ _ _ Shared02.fact1009 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact978 : ¬(SecondCountableTopology (sp15)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact979 : BaireSpace (sp15) :=
  propLogic90 _ _ _ Shared03.fact906 Shared02.fact984 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact980 : T0Space (sp15) :=
  propLogic90 _ _ _ Shared03.fact951 Shared02.fact1029 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp30)))
private theorem fact981 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic91 _ _ _ Shared02.fact1025 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact982 : ¬(T1Space (sp38)) :=
  propLogic91 _ _ _ Shared00.fact668 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact983 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic91 _ _ _ Shared00.fact655 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact984 : ¬(T2Space (sp38)) :=
  propLogic91 _ _ _ Shared00.fact670 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact985 : TopologyByExample.DSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact940 Shared02.fact1017 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact986 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic90 _ _ _ Shared02.fact105 Shared00.fact671 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact987 : TopologyByExample.SoberSpace (sp38) :=
  propLogic90 _ _ _ Shared02.fact102 Shared00.fact662 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact988 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic91 _ _ _ Shared02.fact975 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact989 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact941 Shared02.fact1018 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact990 : TopologyByExample.BSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact936 Shared02.fact1038 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact991 : TopologyByExample.CSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact937 Shared02.fact987 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact992 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact916 Shared02.fact1000 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact993 : ¬(CompactSpace (sp38)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact994 : LocallyCompactSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact915 Shared02.fact1012 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact995 : PrespectralSpace (sp38) :=
  propLogic90 _ _ _ Shared02.fact89 Shared02.fact1044 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact996 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic91 _ _ _ Shared02.fact989 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact997 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact998 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic91 _ _ _ Shared00.fact674 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact999 : ¬(Finite (sp38)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1000 : ¬(Countable (sp38)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1001 : ¬(FirstCountableTopology (sp38)) :=
  propLogic91 _ _ _ Shared02.fact1008 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1002 : ¬(SecondCountableTopology (sp38)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1003 : BaireSpace (sp38) :=
  propLogic90 _ _ _ Shared03.fact906 Shared02.fact983 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1004 : T0Space (sp38) :=
  propLogic90 _ _ _ Shared03.fact951 Shared02.fact1028 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
private theorem fact1005 : TopologyByExample.TDSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact329 fact714 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1006 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2091 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2091
private theorem fact1007 : ¬(T1Space (sp60)) :=
  have _h2092 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2093 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared03.fact330 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h2096 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2097 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic97 _ _ _ Shared03.fact320 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1009 : ¬(T2Space (sp60)) :=
  have _h2100 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2101 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared03.fact331 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1010 : TopologyByExample.DSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact316 fact721 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1011 : TopologyByExample.SoberSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact327 fact723 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1012 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic4 _ _ fact1011 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h2110 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2111 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact787 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2114 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2115 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic62 _ _ _ _ _ fact789 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2118 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2119 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact792 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2122 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2123 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact791 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1017 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact314 fact734 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1018 : CompactSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact310 fact731 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1019 : LocallyCompactSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact313 fact733 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1020 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic99 _ _ _ Shared03.fact720 Shared03.fact719 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1021 : PrespectralSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic27 _ _ _ fact1020 fact733 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1022 : PrespectralSpace (sp60) :=
  propLogic27 _ _ _ Shared03.fact311 fact1021 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1023 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h2138 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2139 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic57 _ _ _ _ _ Shared03.fact309 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2142 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2143 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact800 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2146 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2147 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic61 _ _ _ Shared03.fact333 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1026 : ¬(Finite (sp60)) :=
  have _h2150 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2151 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact803 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1027 : ¬(Countable (sp60)) :=
  have _h2154 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2155 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic59 _ _ _ fact805 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1028 : ¬(FirstCountableTopology (sp60)) :=
  have _h2158 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  propLogic38 _ _ fact747 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1029 : ¬(SecondCountableTopology (sp60)) :=
  have _h2161 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  propLogic38 _ _ fact749 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1030 : BaireSpace (sp60) :=
  have _h2164 : Nonempty TopologyByExample.PosetTwoZeros := condition1006
  have _h2165 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition718
  propLogic64 _ _ _ _ _ _ _ Shared03.fact307 fact733 fact751 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1031 : T0Space (sp60) :=
  propLogic27 _ _ _ Shared03.fact328 fact753 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic91 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1033 : ¬(T1Space (sp25)) :=
  propLogic92 _ _ _ Shared03.fact330 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic92 _ _ _ Shared03.fact320 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1035 : ¬(T2Space (sp25)) :=
  propLogic92 _ _ _ Shared03.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1036 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic91 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1037 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic91 _ _ _ Shared03.fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1038 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic91 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1039 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic91 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1040 : TopologyByExample.BSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact305 fact317 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1041 : CompactSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact310 Shared03.fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1042 : PrespectralSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact311 fact327 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1043 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic92 _ _ _ Shared03.fact322 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1044 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic92 _ _ _ Shared03.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1045 : ¬(Finite (sp25)) :=
  propLogic92 _ _ _ Shared03.fact317 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1046 : ¬(Countable (sp25)) :=
  propLogic91 _ _ _ Shared03.fact472 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1047 : BaireSpace (sp25) :=
  propLogic90 _ _ _ Shared03.fact307 Shared03.fact466 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp47)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic41 _ _ fact178 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1049 : ¬(T1Space (sp7)) :=
  have _h2204 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2207 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact1051 : ¬(T2Space (sp7)) :=
  have _h2210 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic41 _ _ fact182 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic41 _ _ fact183 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic41 _ _ fact184 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic93 _ _ fact185 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic94 _ _ _ fact186 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic41 _ _ fact187 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1058 : TopologyByExample.CSpace (sp7) :=
  propLogic42 _ _ fact188 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic42 _ _ fact189 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1060 : ¬(CompactSpace (sp7)) :=
  propLogic41 _ _ fact190 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1061 : LocallyCompactSpace (sp7) :=
  propLogic42 _ _ fact191 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1062 : ¬(PrespectralSpace (sp7)) :=
  propLogic41 _ _ fact192 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1063 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic42 _ _ fact193 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic41 _ _ fact194 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2239 : Nonempty (sp23) := condition203
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1066 : ¬(Finite (sp7)) :=
  propLogic41 _ _ fact196 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1067 : ¬(Countable (sp7)) :=
  propLogic41 _ _ fact197 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1068 : ¬(FirstCountableTopology (sp7)) :=
  propLogic41 _ _ fact198 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1069 : ¬(SecondCountableTopology (sp7)) :=
  propLogic41 _ _ fact199 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1070 : BaireSpace (sp7) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1071 : T0Space (sp7) :=
  propLogic42 _ _ fact201 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1072 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact503 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1073 : ¬(T1Space (sp32)) :=
  propLogic91 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact495 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1075 : ¬(T2Space (sp32)) :=
  propLogic91 _ _ _ Shared01.fact509 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact487 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1077 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact501 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic90 _ _ _ Shared03.fact725 Shared01.fact482 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1084 : ¬(CompactSpace (sp32)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1085 : LocallyCompactSpace (sp32) :=
  propLogic90 _ _ _ Shared03.fact722 Shared01.fact496 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1086 : PrespectralSpace (sp32) :=
  propLogic90 _ _ _ Shared03.fact723 Shared01.fact477 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1087 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic90 _ _ _ Shared00.fact202 Shared01.fact472 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic91 _ _ _ Shared01.fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1090 : ¬(Finite (sp32)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1091 : ¬(Countable (sp32)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1092 : ¬(FirstCountableTopology (sp32)) :=
  propLogic91 _ _ _ Shared01.fact491 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1093 : ¬(SecondCountableTopology (sp32)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1094 : BaireSpace (sp32) :=
  propLogic90 _ _ _ Shared03.fact709 Shared01.fact468 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1095 : T0Space (sp32) :=
  propLogic90 _ _ _ Shared03.fact733 Shared01.fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1096 : TopologyByExample.TDSpace (sp28) :=
  propLogic42 _ _ fact251 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1097 : Nonempty (sp50) := by
  have h2305 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h2305
  have h2304 : Nonempty (sp50) := inferInstance
  exact h2304
private theorem fact1098 : ¬(T1Space (sp28)) :=
  have _h2306 : Nonempty (sp50) := condition1097
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2309 : Nonempty (sp50) := condition1097
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1100 : ¬(T2Space (sp28)) :=
  have _h2312 : Nonempty (sp50) := condition1097
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1101 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic41 _ _ fact255 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic41 _ _ fact256 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic41 _ _ fact257 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic93 _ _ fact258 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic94 _ _ _ fact259 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic41 _ _ fact260 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic41 _ _ fact261 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic42 _ _ fact262 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1109 : ¬(CompactSpace (sp28)) :=
  propLogic41 _ _ fact263 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1110 : LocallyCompactSpace (sp28) :=
  propLogic42 _ _ fact264 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1111 : PrespectralSpace (sp28) :=
  propLogic42 _ _ fact265 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1112 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic42 _ _ fact266 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic41 _ _ fact267 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2341 : Nonempty (sp50) := condition1097
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1115 : ¬(Finite (sp28)) :=
  propLogic41 _ _ fact269 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1116 : ¬(Countable (sp28)) :=
  propLogic41 _ _ fact270 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1117 : ¬(FirstCountableTopology (sp28)) :=
  propLogic41 _ _ fact271 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1118 : ¬(SecondCountableTopology (sp28)) :=
  propLogic41 _ _ fact272 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1119 : BaireSpace (sp28) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1120 : T0Space (sp28) :=
  propLogic42 _ _ fact274 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic91 _ _ _ Shared03.fact662 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1122 : ¬(T1Space (sp51)) :=
  propLogic91 _ _ _ Shared03.fact666 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic91 _ _ _ Shared03.fact654 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1124 : ¬(T2Space (sp51)) :=
  propLogic91 _ _ _ Shared03.fact668 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1125 : TopologyByExample.DSpace (sp51) :=
  propLogic90 _ _ _ Shared03.fact727 Shared03.fact648 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1126 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic91 _ _ _ Shared03.fact669 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1127 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic91 _ _ _ Shared03.fact660 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1132 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic90 _ _ _ Shared03.fact725 Shared03.fact641 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1133 : ¬(CompactSpace (sp51)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1134 : LocallyCompactSpace (sp51) :=
  propLogic90 _ _ _ Shared03.fact722 Shared03.fact655 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1135 : PrespectralSpace (sp51) :=
  propLogic90 _ _ _ Shared03.fact723 Shared03.fact637 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1136 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic90 _ _ _ Shared00.fact202 Shared03.fact632 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic91 _ _ _ Shared03.fact672 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1139 : ¬(Finite (sp51)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1140 : ¬(Countable (sp51)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1141 : ¬(FirstCountableTopology (sp51)) :=
  propLogic91 _ _ _ Shared03.fact652 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1142 : ¬(SecondCountableTopology (sp51)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1143 : BaireSpace (sp51) :=
  propLogic90 _ _ _ Shared03.fact709 Shared03.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1144 : T0Space (sp51) :=
  propLogic90 _ _ _ Shared03.fact733 Shared03.fact664 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact1145 : TopologyByExample.TDSpace (sp54) :=
  propLogic67 _ _ _ Shared00.fact196 Shared00.fact303 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1146 : ¬(T1Space (sp54)) :=
  propLogic51 _ _ _ Shared00.fact306 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact296 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1148 : ¬(T2Space (sp54)) :=
  propLogic51 _ _ _ Shared00.fact307 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1149 : TopologyByExample.DSpace (sp54) :=
  propLogic67 _ _ _ Shared03.fact727 Shared00.fact290 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1150 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact308 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact302 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic48 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1156 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic67 _ _ _ Shared03.fact725 Shared00.fact285 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1157 : ¬(CompactSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1158 : LocallyCompactSpace (sp54) :=
  propLogic67 _ _ _ Shared03.fact722 Shared00.fact297 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1159 : PrespectralSpace (sp54) :=
  propLogic67 _ _ _ Shared03.fact723 Shared00.fact282 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1160 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic67 _ _ _ Shared00.fact202 Shared00.fact280 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic51 _ _ _ Shared00.fact309 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1163 : ¬(Finite (sp54)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1164 : ¬(Countable (sp54)) :=
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1165 : ¬(FirstCountableTopology (sp54)) :=
  propLogic51 _ _ _ Shared00.fact294 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1166 : ¬(SecondCountableTopology (sp54)) :=
  propLogic48 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1167 : BaireSpace (sp54) :=
  propLogic67 _ _ _ Shared03.fact709 Shared00.fact276 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1168 : T0Space (sp54) :=
  propLogic67 _ _ _ Shared03.fact733 Shared00.fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))
private theorem fact1169 : TopologyByExample.TDSpace (sp68) :=
  propLogic69 _ _ _ Shared00.fact196 Shared03.fact656 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1170 : T1Space (sp68) :=
  propLogic69 _ _ _ Shared03.fact717 Shared03.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1171 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact653 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1172 : ¬(T2Space (sp68)) :=
  propLogic59 _ _ _ Shared03.fact667 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1173 : TopologyByExample.DSpace (sp68) :=
  propLogic69 _ _ _ Shared03.fact727 Shared03.fact616 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1174 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1175 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic59 _ _ _ Shared03.fact611 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact657 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact620 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact619 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1180 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic69 _ _ _ Shared03.fact725 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1181 : ¬(CompactSpace (sp68)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1182 : LocallyCompactSpace (sp68) :=
  propLogic69 _ _ _ Shared03.fact722 Shared03.fact638 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1183 : PrespectralSpace (sp68) :=
  propLogic69 _ _ _ Shared03.fact723 Shared03.fact636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1184 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic69 _ _ _ Shared00.fact202 Shared01.fact115 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1186 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic59 _ _ _ Shared03.fact671 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1187 : ¬(Finite (sp68)) :=
  propLogic59 _ _ _ Shared03.fact650 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1188 : ¬(Countable (sp68)) :=
  propLogic59 _ _ _ Shared03.fact644 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1189 : ¬(FirstCountableTopology (sp68)) :=
  propLogic59 _ _ _ Shared03.fact610 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1190 : ¬(SecondCountableTopology (sp68)) :=
  propLogic59 _ _ _ Shared03.fact649 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1191 : BaireSpace (sp68) :=
  propLogic69 _ _ _ Shared03.fact709 Shared03.fact622 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1192 : T0Space (sp68) :=
  propLogic69 _ _ _ Shared03.fact733 Shared03.fact663 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (CofiniteTopology ℝ)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp65)) :=
  propLogic51 _ _ _ Shared03.fact661 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1194 : ¬(T1Space (sp65)) :=
  propLogic51 _ _ _ Shared03.fact665 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic51 _ _ _ Shared01.fact777 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1196 : ¬(T2Space (sp65)) :=
  propLogic51 _ _ _ Shared01.fact778 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1197 : TopologyByExample.DSpace (sp65) :=
  propLogic67 _ _ _ Shared03.fact727 Shared03.fact647 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1198 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic67 _ _ _ Shared00.fact222 Shared03.fact627 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1199 : TopologyByExample.SoberSpace (sp65) :=
  propLogic67 _ _ _ Shared00.fact220 Shared03.fact626 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic48 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1201 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic48 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1202 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1203 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1204 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic67 _ _ _ Shared03.fact725 Shared03.fact640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1205 : ¬(CompactSpace (sp65)) :=
  propLogic48 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1206 : LocallyCompactSpace (sp65) :=
  propLogic67 _ _ _ Shared03.fact722 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1207 : PrespectralSpace (sp65) :=
  propLogic67 _ _ _ Shared03.fact723 Shared03.fact624 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1208 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic67 _ _ _ Shared00.fact202 Shared01.fact775 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic48 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1210 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic51 _ _ _ Shared01.fact780 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1211 : ¬(Finite (sp65)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1212 : ¬(Countable (sp65)) :=
  propLogic48 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1213 : ¬(FirstCountableTopology (sp65)) :=
  propLogic51 _ _ _ Shared02.fact822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1214 : ¬(SecondCountableTopology (sp65)) :=
  propLogic48 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1215 : BaireSpace (sp65) :=
  propLogic67 _ _ _ Shared03.fact709 Shared01.fact774 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1216 : T0Space (sp65) :=
  propLogic67 _ _ _ Shared03.fact733 Shared03.fact646 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1218 : ¬(T1Space (sp29)) :=
  propLogic91 _ _ _ Shared03.fact483 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1219 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact476 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1220 : ¬(T2Space (sp29)) :=
  propLogic91 _ _ _ Shared03.fact484 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1221 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1222 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact485 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1223 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1224 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic91 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1225 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1226 : TopologyByExample.BSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact936 fact317 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1227 : TopologyByExample.CSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact937 Shared03.fact467 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1228 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact916 Shared03.fact471 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1229 : ¬(CompactSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1230 : LocallyCompactSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact915 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1231 : PrespectralSpace (sp29) :=
  propLogic90 _ _ _ Shared02.fact89 fact327 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1232 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic90 _ _ _ Shared02.fact86 Shared03.fact469 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic91 _ _ _ Shared03.fact486 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1235 : ¬(Finite (sp29)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1236 : ¬(Countable (sp29)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1237 : ¬(FirstCountableTopology (sp29)) :=
  propLogic91 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1238 : ¬(SecondCountableTopology (sp29)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1239 : BaireSpace (sp29) :=
  propLogic90 _ _ _ Shared03.fact906 Shared03.fact466 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1240 : T0Space (sp29) :=
  propLogic90 _ _ _ Shared03.fact951 Shared03.fact482 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp47)))
private theorem fact1241 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1085 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1242 : ¬(T1Space (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1087 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1079 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1244 : ¬(T2Space (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1088 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1245 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1076 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1246 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1089 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1247 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1084 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1248 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1064 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1249 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact941 Shared00.fact1082 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1250 : TopologyByExample.BSpace (sp55) :=
  propLogic69 _ _ _ Shared03.fact281 Shared02.fact985 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : TopologyByExample.BSpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact936 fact1250 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1252 : TopologyByExample.CSpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact937 Shared00.fact1069 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1253 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact916 Shared00.fact1074 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1254 : ¬(CompactSpace (sp34)) :=
  propLogic92 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1255 : LocallyCompactSpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact915 Shared00.fact1080 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1256 : PrespectralSpace (sp55) :=
  propLogic69 _ _ _ Shared03.fact291 Shared03.fact1006 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : PrespectralSpace (sp34) :=
  propLogic90 _ _ _ Shared02.fact89 fact1256 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic90 _ _ _ Shared02.fact86 Shared00.fact1071 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic92 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1090 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1261 : ¬(Finite (sp34)) :=
  propLogic92 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1262 : ¬(Countable (sp34)) :=
  propLogic92 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1263 : ¬(FirstCountableTopology (sp34)) :=
  propLogic91 _ _ _ Shared00.fact1078 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1264 : ¬(SecondCountableTopology (sp34)) :=
  propLogic92 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1265 : BaireSpace (sp34) :=
  propLogic90 _ _ _ Shared03.fact906 Shared00.fact1066 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1266 : T0Space (sp34) :=
  propLogic90 _ _ _ Shared03.fact951 Shared00.fact1086 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp55)))
private theorem fact1267 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact298 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1268 : ¬(T1Space (sp62)) :=
  propLogic59 _ _ _ Shared03.fact300 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1269 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact295 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1270 : ¬(T2Space (sp62)) :=
  propLogic59 _ _ _ Shared03.fact301 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1271 : TopologyByExample.DSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact940 Shared03.fact284 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1272 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic69 _ _ _ Shared02.fact105 Shared03.fact286 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1273 : TopologyByExample.SoberSpace (sp62) :=
  propLogic69 _ _ _ Shared02.fact102 Shared03.fact285 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1274 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic59 _ _ _ Shared03.fact280 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1275 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact941 Shared03.fact296 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1276 : TopologyByExample.BSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact936 Shared03.fact281 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1277 : TopologyByExample.CSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact937 Shared03.fact282 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1278 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact916 Shared03.fact292 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1279 : ¬(CompactSpace (sp62)) :=
  propLogic61 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1280 : LocallyCompactSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact915 Shared03.fact283 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1281 : PrespectralSpace (sp62) :=
  propLogic69 _ _ _ Shared02.fact89 Shared03.fact291 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1282 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic69 _ _ _ Shared02.fact86 Shared03.fact289 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1283 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic61 _ _ _ Shared03.fact931 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1284 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic59 _ _ _ Shared03.fact303 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1285 : ¬(Finite (sp62)) :=
  propLogic61 _ _ _ Shared03.fact909 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1286 : ¬(Countable (sp62)) :=
  propLogic61 _ _ _ Shared03.fact921 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1287 : ¬(FirstCountableTopology (sp62)) :=
  propLogic59 _ _ _ Shared03.fact279 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1288 : ¬(SecondCountableTopology (sp62)) :=
  propLogic61 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1289 : BaireSpace (sp62) :=
  propLogic69 _ _ _ Shared03.fact906 Shared03.fact287 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1290 : T0Space (sp62) :=
  propLogic69 _ _ _ Shared03.fact951 Shared03.fact299 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1291 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic91 _ _ _ Shared03.fact481 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1292 : ¬(T1Space (sp11)) :=
  propLogic92 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1293 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic92 _ _ _ Shared03.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1294 : ¬(T2Space (sp11)) :=
  propLogic92 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1295 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic91 _ _ _ Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1296 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic91 _ _ _ Shared03.fact485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1297 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic91 _ _ _ Shared03.fact480 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1298 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic91 _ _ _ Shared03.fact465 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1299 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic91 _ _ _ Shared03.fact478 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1300 : TopologyByExample.BSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact77 fact317 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1301 : TopologyByExample.CSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact87 Shared03.fact467 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1302 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact100 Shared03.fact471 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1303 : CompactSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact91 Shared03.fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1304 : LocallyCompactSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact116 Shared03.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1305 : PrespectralSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact95 fact327 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1306 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact88 Shared03.fact469 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1307 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic92 _ _ _ Shared03.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1308 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic92 _ _ _ Shared03.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1309 : ¬(Finite (sp11)) :=
  propLogic92 _ _ _ Shared03.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1310 : ¬(Countable (sp11)) :=
  propLogic92 _ _ _ Shared03.fact102 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1311 : ¬(FirstCountableTopology (sp11)) :=
  propLogic91 _ _ _ Shared03.fact475 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1312 : ¬(SecondCountableTopology (sp11)) :=
  propLogic92 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1313 : BaireSpace (sp11) :=
  propLogic90 _ _ _ Shared03.fact84 Shared03.fact466 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1314 : T0Space (sp11) :=
  propLogic90 _ _ _ Shared03.fact134 Shared03.fact482 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp47)))
private theorem fact1315 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1085 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1316 : ¬(T1Space (sp14)) :=
  propLogic92 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1317 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic92 _ _ _ Shared03.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1318 : ¬(T2Space (sp14)) :=
  propLogic92 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1319 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1076 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1089 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1084 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1322 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1064 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1323 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact120 Shared00.fact1082 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1324 : TopologyByExample.BSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact77 fact1250 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1325 : TopologyByExample.CSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact87 Shared00.fact1069 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1326 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact100 Shared00.fact1074 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1327 : CompactSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact91 Shared00.fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1328 : LocallyCompactSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact116 Shared00.fact1080 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1329 : PrespectralSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact95 fact1256 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1330 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact88 Shared00.fact1071 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1331 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic92 _ _ _ Shared03.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1332 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic92 _ _ _ Shared03.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1333 : ¬(Finite (sp14)) :=
  propLogic92 _ _ _ Shared03.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1334 : ¬(Countable (sp14)) :=
  propLogic92 _ _ _ Shared03.fact102 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1335 : ¬(FirstCountableTopology (sp14)) :=
  propLogic91 _ _ _ Shared00.fact1078 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1336 : ¬(SecondCountableTopology (sp14)) :=
  propLogic92 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1337 : BaireSpace (sp14) :=
  propLogic90 _ _ _ Shared03.fact84 Shared00.fact1066 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1338 : T0Space (sp14) :=
  propLogic90 _ _ _ Shared03.fact134 Shared00.fact1086 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp55)))
private theorem fact1339 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic59 _ _ _ Shared03.fact298 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1340 : ¬(T1Space (sp36)) :=
  propLogic61 _ _ _ Shared03.fact135 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic61 _ _ _ Shared03.fact115 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1342 : ¬(T2Space (sp36)) :=
  propLogic61 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1343 : TopologyByExample.DSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact103 Shared03.fact284 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1344 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact141 Shared03.fact286 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1345 : TopologyByExample.SoberSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact127 Shared03.fact285 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic59 _ _ _ Shared03.fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1347 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact120 Shared03.fact296 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1348 : TopologyByExample.BSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact77 Shared03.fact281 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1349 : TopologyByExample.CSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact87 Shared03.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1350 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact100 Shared03.fact292 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1351 : CompactSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact91 Shared03.fact290 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1352 : LocallyCompactSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact116 Shared03.fact283 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1353 : PrespectralSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact95 Shared03.fact291 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1354 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact88 Shared03.fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic61 _ _ _ Shared03.fact104 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic61 _ _ _ Shared03.fact148 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1357 : ¬(Finite (sp36)) :=
  propLogic61 _ _ _ Shared03.fact105 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1358 : ¬(Countable (sp36)) :=
  propLogic61 _ _ _ Shared03.fact102 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1359 : ¬(FirstCountableTopology (sp36)) :=
  propLogic59 _ _ _ Shared03.fact279 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1360 : ¬(SecondCountableTopology (sp36)) :=
  propLogic61 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1361 : BaireSpace (sp36) :=
  propLogic69 _ _ _ Shared03.fact84 Shared03.fact287 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1362 : T0Space (sp36) :=
  propLogic69 _ _ _ Shared03.fact134 Shared03.fact299 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1363 : TopologicalSpace.NoetherianSpace (sp55) :=
  propLogic69 _ _ _ Shared03.fact288 Shared03.fact926 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact407 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1365 : ¬(T1Space (sp8)) :=
  propLogic59 _ _ _ Shared00.fact410 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact400 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1367 : ¬(T2Space (sp8)) :=
  propLogic59 _ _ _ Shared00.fact412 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1368 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact391 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact413 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact406 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic59 _ _ _ Shared00.fact369 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact402 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact707 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact711 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact726 Shared00.fact386 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1376 : ¬(CompactSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact714 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1377 : LocallyCompactSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact731 Shared00.fact401 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1378 : PrespectralSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact724 Shared00.fact383 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1379 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact712 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic61 _ _ _ Shared03.fact732 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic59 _ _ _ Shared00.fact420 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1382 : ¬(Finite (sp8)) :=
  propLogic59 _ _ _ Shared00.fact394 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1383 : ¬(Countable (sp8)) :=
  propLogic59 _ _ _ Shared00.fact389 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1384 : FirstCountableTopology (sp8) :=
  propLogic69 _ _ _ Shared03.fact730 Shared00.fact396 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1385 : ¬(SecondCountableTopology (sp8)) :=
  propLogic59 _ _ _ Shared00.fact404 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1386 : BaireSpace (sp8) :=
  propLogic69 _ _ _ Shared03.fact710 Shared00.fact374 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1387 : T0Space (sp8) :=
  propLogic69 _ _ _ Shared03.fact734 Shared00.fact408 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1388 : TopologyByExample.TDSpace (sp27) :=
  propLogic90 _ _ _ Shared00.fact196 Shared03.fact416 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1389 : ¬(T1Space (sp27)) :=
  propLogic91 _ _ _ Shared03.fact419 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact407 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1391 : ¬(T2Space (sp27)) :=
  propLogic91 _ _ _ Shared03.fact421 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact400 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact422 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact414 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact725 Shared03.fact397 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1400 : ¬(CompactSpace (sp27)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1401 : LocallyCompactSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact722 Shared03.fact408 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1402 : PrespectralSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact723 Shared03.fact395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1403 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact392 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic91 _ _ _ Shared03.fact423 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1406 : ¬(Finite (sp27)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1407 : ¬(Countable (sp27)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1408 : FirstCountableTopology (sp27) :=
  propLogic90 _ _ _ Shared03.fact729 Shared03.fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1409 : ¬(SecondCountableTopology (sp27)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1410 : BaireSpace (sp27) :=
  propLogic90 _ _ _ Shared03.fact709 Shared03.fact389 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1411 : T0Space (sp27) :=
  propLogic90 _ _ _ Shared03.fact733 Shared03.fact418 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic59 _ _ _ Shared02.fact766 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1413 : ¬(T1Space (sp40)) :=
  propLogic59 _ _ _ Shared02.fact769 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1414 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic59 _ _ _ Shared02.fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1415 : ¬(T2Space (sp40)) :=
  propLogic59 _ _ _ Shared02.fact771 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1416 : TopologyByExample.DSpace (sp40) :=
  propLogic69 _ _ _ Shared03.fact727 Shared02.fact751 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1417 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic69 _ _ _ Shared00.fact222 Shared02.fact772 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1418 : TopologyByExample.SoberSpace (sp40) :=
  propLogic69 _ _ _ Shared00.fact220 Shared02.fact765 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1419 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic61 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1421 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1422 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1423 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic69 _ _ _ Shared03.fact725 Shared02.fact747 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1424 : ¬(CompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1425 : LocallyCompactSpace (sp40) :=
  propLogic69 _ _ _ Shared03.fact722 Shared02.fact758 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1426 : PrespectralSpace (sp40) :=
  propLogic69 _ _ _ Shared03.fact723 Shared02.fact744 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1427 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic59 _ _ _ Shared02.fact740 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1428 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1429 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic59 _ _ _ Shared02.fact775 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1430 : ¬(Finite (sp40)) :=
  propLogic61 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1431 : ¬(Countable (sp40)) :=
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1432 : FirstCountableTopology (sp40) :=
  propLogic69 _ _ _ Shared03.fact729 Shared02.fact755 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1433 : ¬(SecondCountableTopology (sp40)) :=
  propLogic61 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1434 : BaireSpace (sp40) :=
  propLogic69 _ _ _ Shared03.fact709 Shared02.fact736 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1435 : T0Space (sp40) :=
  propLogic69 _ _ _ Shared03.fact733 Shared02.fact768 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1436 : TopologyByExample.TDSpace (sp59) :=
  propLogic27 _ _ _ Shared00.fact196 Shared03.fact457 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1437 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2989 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2989
private theorem fact1438 : ¬(T1Space (sp59)) :=
  have _h2988 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h2990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ Shared03.fact602 («conditional_rule.product-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2993 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h2994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic58 _ _ _ Shared01.fact222 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1440 : ¬(T2Space (sp59)) :=
  have _h2997 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h2998 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ Shared01.fact229 («conditional_rule.product-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1441 : TopologyByExample.DSpace (sp59) :=
  propLogic27 _ _ _ Shared03.fact727 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1442 : TopologyByExample.SoberSpace (sp59) :=
  propLogic27 _ _ _ Shared00.fact220 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1443 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic4 _ _ fact1442 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h3007 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.product-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h3011 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3012 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic65 _ _ _ _ _ Shared00.fact218 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h3015 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.product-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h3019 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3020 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.product-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic27 _ _ _ Shared03.fact725 Shared03.fact442 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1449 : ¬(CompactSpace (sp59)) :=
  have _h3025 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3026 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1450 : LocallyCompactSpace (sp59) :=
  propLogic27 _ _ _ Shared03.fact722 Shared03.fact428 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1451 : PrespectralSpace (sp59) :=
  propLogic27 _ _ _ Shared03.fact723 Shared03.fact440 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h3033 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3034 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic84 _ _ _ _ _ Shared03.fact436 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h3037 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3038 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ Shared03.fact451 («conditional_rule.product-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3041 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3042 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ Shared01.fact232 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1455 : ¬(Finite (sp59)) :=
  have _h3045 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3046 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic59 _ _ _ Shared01.fact220 («conditional_rule.product-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1456 : ¬(Countable (sp59)) :=
  have _h3049 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3050 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.product-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1457 : FirstCountableTopology (sp59) :=
  propLogic27 _ _ _ Shared03.fact729 Shared03.fact447 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1458 : ¬(SecondCountableTopology (sp59)) :=
  have _h3055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic38 _ _ Shared00.fact219 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1459 : BaireSpace (sp59) :=
  have _h3058 : Nonempty TopologyByExample.OmegaOne := condition518
  have _h3059 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1437
  propLogic64 _ _ _ _ _ _ _ Shared03.fact709 Shared03.fact428 Shared03.fact432 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1460 : T0Space (sp59) :=
  propLogic27 _ _ _ Shared03.fact733 Shared03.fact456 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact407 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1462 : ¬(T1Space (sp31)) :=
  propLogic91 _ _ _ Shared00.fact410 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact400 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1464 : ¬(T2Space (sp31)) :=
  propLogic91 _ _ _ Shared00.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1465 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact391 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1466 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact413 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1467 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact406 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1468 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic92 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1469 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic92 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic92 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic92 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1472 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic90 _ _ _ Shared03.fact725 Shared00.fact386 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1473 : ¬(CompactSpace (sp31)) :=
  propLogic92 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1474 : LocallyCompactSpace (sp31) :=
  propLogic90 _ _ _ Shared03.fact722 Shared00.fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1475 : PrespectralSpace (sp31) :=
  propLogic90 _ _ _ Shared03.fact723 Shared00.fact383 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1476 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic90 _ _ _ Shared00.fact202 Shared00.fact379 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1477 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic92 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1478 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic91 _ _ _ Shared00.fact420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1479 : ¬(Finite (sp31)) :=
  propLogic92 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1480 : ¬(Countable (sp31)) :=
  propLogic92 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1481 : FirstCountableTopology (sp31) :=
  propLogic90 _ _ _ Shared03.fact729 Shared00.fact396 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1482 : ¬(SecondCountableTopology (sp31)) :=
  propLogic92 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1483 : BaireSpace (sp31) :=
  propLogic90 _ _ _ Shared03.fact709 Shared00.fact374 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1484 : T0Space (sp31) :=
  propLogic90 _ _ _ Shared03.fact733 Shared00.fact408 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1485 : TopologyByExample.TDSpace (sp56) :=
  propLogic69 _ _ _ Shared00.fact196 Shared03.fact68 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1486 : ¬(T1Space (sp56)) :=
  propLogic59 _ _ _ Shared03.fact69 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1487 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact66 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1488 : ¬(T2Space (sp56)) :=
  propLogic59 _ _ _ Shared03.fact70 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1489 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1490 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1491 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact67 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic61 _ _ _ Shared00.fact195 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1493 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact61 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1494 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1495 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1496 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact725 Shared03.fact58 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1497 : ¬(CompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1498 : LocallyCompactSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact722 Shared03.fact57 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1499 : PrespectralSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact723 Shared03.fact49 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1500 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic69 _ _ _ Shared00.fact202 Shared03.fact47 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1501 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1502 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic59 _ _ _ Shared03.fact71 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1503 : ¬(Finite (sp56)) :=
  propLogic59 _ _ _ Shared03.fact62 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1504 : ¬(Countable (sp56)) :=
  propLogic59 _ _ _ Shared03.fact59 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1505 : FirstCountableTopology (sp56) :=
  propLogic69 _ _ _ Shared03.fact729 Shared03.fact63 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1506 : ¬(SecondCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared03.fact54 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1507 : BaireSpace (sp56) :=
  propLogic69 _ _ _ Shared03.fact709 Shared03.fact44 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1508 : T0Space (sp56) :=
  propLogic69 _ _ _ Shared03.fact733 Shared03.fact64 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1509 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic41 _ _ fact591 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1510 : Nonempty (sp48) := by
  have h3163 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h3163
  have h3162 : Nonempty (sp48) := inferInstance
  exact h3162
private theorem fact1511 : ¬(T1Space (sp26)) :=
  have _h3164 : Nonempty (sp48) := condition1510
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1512 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3167 : Nonempty (sp48) := condition1510
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1513 : ¬(T2Space (sp26)) :=
  have _h3170 : Nonempty (sp48) := condition1510
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1514 : TopologyByExample.DSpace (sp26) :=
  propLogic42 _ _ fact595 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1515 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic41 _ _ fact596 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1516 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic41 _ _ fact597 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1517 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ fact598 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1518 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ fact599 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1519 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic41 _ _ fact600 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1520 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic41 _ _ fact601 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1521 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic42 _ _ fact602 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1522 : ¬(CompactSpace (sp26)) :=
  propLogic41 _ _ fact603 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1523 : LocallyCompactSpace (sp26) :=
  propLogic42 _ _ fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1524 : PrespectralSpace (sp26) :=
  propLogic42 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1525 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic42 _ _ fact606 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1526 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic41 _ _ fact607 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1527 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3199 : Nonempty (sp48) := condition1510
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1528 : ¬(Finite (sp26)) :=
  propLogic41 _ _ fact609 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1529 : ¬(Countable (sp26)) :=
  propLogic41 _ _ fact610 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1530 : FirstCountableTopology (sp26) :=
  propLogic42 _ _ fact611 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1531 : ¬(SecondCountableTopology (sp26)) :=
  propLogic41 _ _ fact612 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1532 : BaireSpace (sp26) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1533 : T0Space (sp26) :=
  propLogic42 _ _ fact614 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1534 : TopologyByExample.TDSpace (sp52) :=
  propLogic42 _ _ fact639 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1535 : Nonempty (sp67) := by
  have h3217 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h3217
  have h3216 : Nonempty (sp67) := inferInstance
  exact h3216
private theorem fact1536 : ¬(T1Space (sp52)) :=
  have _h3218 : Nonempty (sp67) := condition1535
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1537 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3221 : Nonempty (sp67) := condition1535
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1538 : ¬(T2Space (sp52)) :=
  have _h3224 : Nonempty (sp67) := condition1535
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1539 : TopologyByExample.DSpace (sp52) :=
  propLogic42 _ _ fact643 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1540 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic41 _ _ fact644 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1541 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic41 _ _ fact645 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1542 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic93 _ _ fact646 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1543 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic94 _ _ _ fact647 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1544 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic41 _ _ fact648 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1545 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic41 _ _ fact649 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1546 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic42 _ _ fact650 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1547 : ¬(CompactSpace (sp52)) :=
  propLogic41 _ _ fact651 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1548 : LocallyCompactSpace (sp52) :=
  propLogic42 _ _ fact652 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1549 : PrespectralSpace (sp52) :=
  propLogic42 _ _ fact653 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1550 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic42 _ _ fact654 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1551 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic41 _ _ fact655 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1552 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3253 : Nonempty (sp67) := condition1535
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1553 : ¬(Finite (sp52)) :=
  propLogic41 _ _ fact657 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1554 : ¬(Countable (sp52)) :=
  propLogic41 _ _ fact658 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1555 : FirstCountableTopology (sp52) :=
  propLogic42 _ _ fact659 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1556 : ¬(SecondCountableTopology (sp52)) :=
  propLogic41 _ _ fact660 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1557 : BaireSpace (sp52) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1558 : T0Space (sp52) :=
  propLogic42 _ _ fact662 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1559 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic59 _ _ _ Shared03.fact369 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1560 : ¬(T1Space (sp63)) :=
  propLogic59 _ _ _ Shared03.fact849 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1561 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic59 _ _ _ Shared03.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1562 : ¬(T2Space (sp63)) :=
  propLogic59 _ _ _ Shared03.fact851 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1563 : TopologyByExample.DSpace (sp63) :=
  propLogic69 _ _ _ Shared03.fact727 Shared03.fact813 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1564 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic69 _ _ _ Shared00.fact222 Shared03.fact815 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1565 : TopologyByExample.SoberSpace (sp63) :=
  propLogic69 _ _ _ Shared00.fact220 Shared03.fact814 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1566 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic59 _ _ _ Shared03.fact806 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1567 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic61 _ _ _ Shared00.fact218 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1568 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1569 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1570 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic69 _ _ _ Shared03.fact725 Shared03.fact360 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1571 : ¬(CompactSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact713 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1572 : LocallyCompactSpace (sp63) :=
  propLogic69 _ _ _ Shared03.fact722 Shared03.fact359 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1573 : PrespectralSpace (sp63) :=
  propLogic69 _ _ _ Shared03.fact723 Shared03.fact354 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1574 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic69 _ _ _ Shared00.fact202 Shared02.fact306 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1575 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic61 _ _ _ Shared00.fact217 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1576 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic59 _ _ _ Shared02.fact774 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1577 : ¬(Finite (sp63)) :=
  propLogic59 _ _ _ Shared03.fact837 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1578 : ¬(Countable (sp63)) :=
  propLogic61 _ _ _ Shared00.fact213 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1579 : FirstCountableTopology (sp63) :=
  propLogic69 _ _ _ Shared03.fact729 Shared03.fact835 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1580 : ¬(SecondCountableTopology (sp63)) :=
  propLogic61 _ _ _ Shared00.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1581 : BaireSpace (sp63) :=
  propLogic69 _ _ _ Shared03.fact709 Shared00.fact173 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1582 : T0Space (sp63) :=
  propLogic69 _ _ _ Shared03.fact733 Shared03.fact373 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1583 : TopologyByExample.TDSpace (sp66) :=
  propLogic35 _ _ Shared00.fact196 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1584 : ¬(T1Space (sp66)) :=
  have _h3318 : Nonempty TopologyByExample.OmegaOne := condition518
  propLogic44 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3321 : Nonempty TopologyByExample.OmegaOne := condition518
  propLogic44 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1586 : ¬(T2Space (sp66)) :=
  have _h3324 : Nonempty TopologyByExample.OmegaOne := condition518
  propLogic44 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1587 : TopologyByExample.DSpace (sp66) :=
  propLogic35 _ _ Shared03.fact727 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1588 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic35 _ _ Shared00.fact222 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1589 : TopologyByExample.SoberSpace (sp66) :=
  propLogic35 _ _ Shared00.fact220 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1590 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic38 _ _ Shared00.fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OmegaOne)))
private theorem fact1591 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic95 _ _ _ Shared00.fact218 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1592 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic36 _ _ Shared00.fact198 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1593 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic36 _ _ Shared00.fact197 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1594 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic35 _ _ Shared03.fact725 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1595 : ¬(CompactSpace (sp66)) :=
  propLogic36 _ _ Shared03.fact713 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1596 : LocallyCompactSpace (sp66) :=
  propLogic35 _ _ Shared03.fact722 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1597 : PrespectralSpace (sp66) :=
  propLogic35 _ _ Shared03.fact723 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1598 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic35 _ _ Shared00.fact202 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1599 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic36 _ _ Shared00.fact217 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1600 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3353 : Nonempty TopologyByExample.OmegaOne := condition518
  propLogic44 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1601 : ¬(Finite (sp66)) :=
  propLogic36 _ _ Shared00.fact215 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1602 : ¬(Countable (sp66)) :=
  propLogic36 _ _ Shared00.fact213 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1603 : FirstCountableTopology (sp66) :=
  propLogic35 _ _ Shared03.fact729 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1604 : ¬(SecondCountableTopology (sp66)) :=
  propLogic36 _ _ Shared00.fact219 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1605 : BaireSpace (sp66) :=
  propLogic31 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1606 : T0Space (sp66) :=
  propLogic35 _ _ Shared03.fact733 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1607 : TopologyByExample.TDSpace (sp33) :=
  propLogic42 _ _ fact1485 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1608 : Nonempty (sp56) := by
  have h3371 : Nonempty TopologyByExample.OmegaOne := condition518
  let : Nonempty TopologyByExample.OmegaOne := h3371
  have h3370 : Nonempty (sp56) := inferInstance
  exact h3370
private theorem fact1609 : ¬(T1Space (sp33)) :=
  have _h3372 : Nonempty (sp56) := condition1608
  propLogic44 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1610 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3375 : Nonempty (sp56) := condition1608
  propLogic44 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1611 : ¬(T2Space (sp33)) :=
  have _h3378 : Nonempty (sp56) := condition1608
  propLogic44 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1612 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic41 _ _ fact1489 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1613 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic41 _ _ fact1490 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1614 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic41 _ _ fact1491 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1615 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ fact1492 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1616 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic41 _ _ fact1493 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1617 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ fact1494 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1618 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic41 _ _ fact1495 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1619 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic42 _ _ fact1496 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1620 : CompactSpace (sp33) :=
  propLogic31 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1621 : LocallyCompactSpace (sp33) :=
  propLogic42 _ _ fact1498 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1622 : PrespectralSpace (sp33) :=
  propLogic42 _ _ fact1499 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1623 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic42 _ _ fact1500 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1624 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ fact1501 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3407 : Nonempty (sp56) := condition1608
  propLogic44 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1626 : ¬(Finite (sp33)) :=
  propLogic41 _ _ fact1503 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1627 : ¬(Countable (sp33)) :=
  propLogic41 _ _ fact1504 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1628 : FirstCountableTopology (sp33) :=
  propLogic42 _ _ fact1505 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1629 : ¬(SecondCountableTopology (sp33)) :=
  propLogic41 _ _ fact1506 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1630 : BaireSpace (sp33) :=
  propLogic42 _ _ fact1507 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1631 : T0Space (sp33) :=
  propLogic42 _ _ fact1508 («conditional_rule.open-extension-t0» (X := (sp56)))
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
-- 00000000001111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) := ⟨fact32, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact32) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_true fact45) (dec_true fact46) (dec_true fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact57, realises41⟩
-- 00000000000101100000000: sum(product(omega-one, cantor-two-origins), product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (26624 : Nat).testBit i.val) :=
  Core.mk_realises 26624 (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_true fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact81, realises43⟩
-- 00001000000101100000000: sum(product(cofinite-naturals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26640 : Nat).testBit i.val) :=
  Core.mk_realises 26640 (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26640 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact105, realises45⟩
-- 00000000011101100000000: sum(discrete-reals, sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact130, fact132, fact134, fact136, fact137, fact139, fact140, fact141, fact143, fact144, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (28160 : Nat).testBit i.val) :=
  Core.mk_realises 28160 (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_true fact125) (dec_true fact127) (dec_true fact129) (dec_false fact130) (dec_true fact132) (dec_true fact134) (dec_false fact136) (dec_false fact137) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact143) (dec_false fact144) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28160 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact148, realises49⟩
-- 00000000111101100000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (28416 : Nat).testBit i.val) :=
  Core.mk_realises 28416 (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_true fact157) (dec_true fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_true fact162) (dec_true fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28416 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact172, realises50⟩
-- 00000000011111100000000: sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact173, fact131, fact133, fact135, fact174, fact138, fact175, fact176, fact142, fact177, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (32256 : Nat).testBit i.val) :=
  Core.mk_realises 32256 (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_true fact124) (dec_true fact126) (dec_true fact128) (dec_true fact173) (dec_true fact131) (dec_true fact133) (dec_false fact135) (dec_false fact174) (dec_false fact138) (dec_false fact175) (dec_false fact176) (dec_false fact142) (dec_false fact177) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32256 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact147, realises57⟩
-- 00000000001101010000000: sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (44032 : Nat).testBit i.val) :=
  Core.mk_realises 44032 (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_true fact191) (dec_false fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact201, realises96⟩
-- 00000000001111010000000: open-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact202, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (48128 : Nat).testBit i.val) :=
  Core.mk_realises 48128 (dec_false fact202) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_true fact213) (dec_true fact214) (dec_true fact215) (dec_true fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact226, realises104⟩
-- 00000000000101110000000: sum(omega-one, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59392 : Nat).testBit i.val) :=
  Core.mk_realises 59392 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_true fact240) (dec_true fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact250, realises106⟩
-- 10000000000101110000000: sum(omega-one, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness107 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises107 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (59393 : Nat).testBit i.val) :=
  Core.mk_realises 59393 (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_true fact264) (dec_true fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow107 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59393 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact274, realises107⟩
-- 00001000000101110000000: sum(omega-one, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59408 : Nat).testBit i.val) :=
  Core.mk_realises 59408 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_true fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact298, realises108⟩
-- 00000000011101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact300, fact302, fact304, fact306, fact308, fact310, fact312, fact314, fact316, fact319, fact321, fact323, fact324, fact326, fact329, fact331, fact332, fact334, fact335, fact336, fact338, fact339, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (60928 : Nat).testBit i.val) :=
  Core.mk_realises 60928 (dec_false fact300) (dec_false fact302) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_false fact316) (dec_true fact319) (dec_true fact321) (dec_true fact323) (dec_false fact324) (dec_true fact326) (dec_true fact329) (dec_true fact331) (dec_false fact332) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact338) (dec_false fact339) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (60928 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact343, realises112⟩
-- 00000000111101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact345, fact347, fact349, fact351, fact353, fact355, fact357, fact359, fact361, fact363, fact365, fact367, fact368, fact370, fact372, fact374, fact375, fact377, fact378, fact379, fact381, fact382, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (61184 : Nat).testBit i.val) :=
  Core.mk_realises 61184 (dec_false fact345) (dec_false fact347) (dec_false fact349) (dec_false fact351) (dec_false fact353) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_true fact361) (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_false fact368) (dec_true fact370) (dec_true fact372) (dec_true fact374) (dec_false fact375) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (61184 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact386, realises113⟩
-- 00000000011111110000000: sum(either-or, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (65024 : Nat).testBit i.val) :=
  Core.mk_realises 65024 (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_true fact397) (dec_true fact398) (dec_true fact400) (dec_true fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact411, realises120⟩
-- 00000000111111110000000: sum(either-or, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (65280 : Nat).testBit i.val) :=
  Core.mk_realises 65280 (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_true fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact436, realises121⟩
-- 00000000011111111000000: sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact299, fact301, fact303, fact305, fact307, fact309, fact311, fact313, fact315, fact318, fact320, fact322, fact399, fact325, fact328, fact330, fact437, fact333, fact438, fact439, fact337, fact440, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (130560 : Nat).testBit i.val) :=
  Core.mk_realises 130560 (dec_false fact299) (dec_false fact301) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_false fact309) (dec_false fact311) (dec_false fact313) (dec_false fact315) (dec_true fact318) (dec_true fact320) (dec_true fact322) (dec_true fact399) (dec_true fact325) (dec_true fact328) (dec_true fact330) (dec_true fact437) (dec_false fact333) (dec_false fact438) (dec_false fact439) (dec_false fact337) (dec_false fact440) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact342, realises128⟩
-- 00000000111111111000000: sum(nat-upper-alexandrov, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact344, fact346, fact348, fact350, fact352, fact354, fact356, fact358, fact360, fact362, fact364, fact366, fact424, fact369, fact371, fact373, fact441, fact376, fact442, fact443, fact380, fact444, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (130816 : Nat).testBit i.val) :=
  Core.mk_realises 130816 (dec_false fact344) (dec_false fact346) (dec_false fact348) (dec_false fact350) (dec_false fact352) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_true fact360) (dec_true fact362) (dec_true fact364) (dec_true fact366) (dec_true fact424) (dec_true fact369) (dec_true fact371) (dec_true fact373) (dec_true fact441) (dec_false fact376) (dec_false fact442) (dec_false fact443) (dec_false fact380) (dec_false fact444) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact385, realises129⟩
-- 00000000000101100000100: sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  Core.mk_realises 1075200 (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_true fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact468, realises243⟩
-- 10000000000101100000100: sum(omega-one, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness244 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises244 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  Core.mk_realises 1075201 (dec_true fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_true fact482) (dec_true fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact489) (dec_false fact490) (dec_false fact491)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow244 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075201 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact492, realises244⟩
-- 10001000000101100000100: sum(omega-one, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  Core.mk_realises 1075217 (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_true fact504) (dec_false fact505) (dec_true fact506) (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_true fact513) (dec_false fact514) (dec_false fact515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact516, realises246⟩
-- 00000000000111100000100: open-extension(sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact517, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  Core.mk_realises 1079296 (dec_false fact517) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_true fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_true fact539) (dec_false fact540) (dec_false fact541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact542, realises253⟩
-- 00000000000101110000100: sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness295 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562, fact563, fact564, fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises295 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  Core.mk_realises 1107968 (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_false fact555) (dec_true fact556) (dec_true fact557) (dec_true fact558) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow295 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact566, realises295⟩
-- 10000000000101110000100: sum(omega-one, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness296 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises296 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  Core.mk_realises 1107969 (dec_true fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_true fact578) (dec_false fact579) (dec_true fact580) (dec_true fact581) (dec_true fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow296 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact590, realises296⟩
-- 00001000000101110000100: sum(omega-one, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness297 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises297 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  Core.mk_realises 1107984 (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_true fact602) (dec_false fact603) (dec_true fact604) (dec_true fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow297 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact614, realises297⟩
-- 10001000000101110000100: sum(omega-one, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness298 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises298 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  Core.mk_realises 1107985 (dec_true fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_false fact627) (dec_true fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow298 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107985 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact638, realises298⟩
-- 11001000000101110000100: sum(omega-one, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness299 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises299 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  Core.mk_realises 1107987 (dec_true fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_true fact650) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow299 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1107987 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)), inferInstance, fact662, realises299⟩
-- 00000000000111110000100: open-extension(sum(omega-one, sum(nat-top-scott, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness305 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact663, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises305 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  Core.mk_realises 1112064 (dec_false fact663) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow305 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact687, realises305⟩
-- 10000000000111110000100: open-extension(sum(omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness306 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact688, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises306 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  Core.mk_realises 1112065 (dec_true fact688) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_true fact709) (dec_false fact710) (dec_false fact711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow306 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1112065 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact712, realises306⟩
-- 11001110000101000000001: product(line-two-origins, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness533 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact715, fact716, fact719, fact720, fact722, fact725, fact724, fact726, fact727, fact728, fact729, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact748, fact750, fact752⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises533 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  Core.mk_realises 4204659 (dec_true fact715) (dec_true fact716) (dec_false fact719) (dec_false fact720) (dec_true fact722) (dec_true fact725) (dec_true fact724) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_true fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact748) (dec_false fact750) (dec_true fact752)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow533 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact754, realises533⟩
-- 00000000001101000000001: closed-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness536 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises536 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  Core.mk_realises 4205568 (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow536 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact778, realises536⟩
-- 11001110000111000000001: product(telophase, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness546 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact779, fact780, fact782, fact783, fact784, fact786, fact785, fact788, fact790, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact801, fact802, fact804, fact806, fact807, fact808, fact809⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises546 : Core.studyRow ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  Core.mk_realises 4208755 (dec_true fact779) (dec_true fact780) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_true fact786) (dec_true fact785) (dec_false fact788) (dec_false fact790) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_false fact798) (dec_false fact799) (dec_false fact801) (dec_false fact802) (dec_false fact804) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow546 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact810, realises546⟩
-- 00000000000101100000001: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness552 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises552 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  Core.mk_realises 4220928 (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow552 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact834, realises552⟩
-- 00001000000101100000001: sum(product(cofinite-reals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness554 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises554 : Core.studyRow (((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  Core.mk_realises 4220944 (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_true fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_true fact857)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow554 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220944 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact858, realises554⟩
-- 10001000000101100000001: sum(omega-one, product(cofinite-reals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness555 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises555 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  Core.mk_realises 4220945 (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact870) (dec_false fact871) (dec_true fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_true fact881)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow555 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220945 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact882, realises555⟩
-- 11001000000101100000001: sum(omega-one, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness556 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises556 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  Core.mk_realises 4220947 (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_true fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow556 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220947 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact906, realises556⟩
-- 00001110000101100000001: sum(omega-one, product(poset-two-zeros, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness557 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) := ⟨fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises557 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  Core.mk_realises 4221040 (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow557 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))), inferInstance, fact930, realises557⟩
-- 00000000011101100000001: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness562 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises562 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  Core.mk_realises 4222464 (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_true fact941) (dec_true fact942) (dec_false fact943) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow562 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact954, realises562⟩
-- 00000000111101100000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness563 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact965, fact966, fact967, fact968, fact969, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises563 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  Core.mk_realises 4222720 (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_true fact965) (dec_true fact966) (dec_true fact967) (dec_false fact968) (dec_true fact969) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_true fact979)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow563 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact980, realises563⟩
-- 00001110111101100000001: sum(discrete-reals, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness564 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises564 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  Core.mk_realises 4222832 (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact987) (dec_false fact988) (dec_true fact989) (dec_true fact990) (dec_true fact991) (dec_true fact992) (dec_false fact993) (dec_true fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow564 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1004, realises564⟩
-- 10001110000111100000001: product(poset-two-zeros, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness571 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact1005, fact1007, fact1008, fact1009, fact1010, fact1012, fact1011, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises571 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  Core.mk_realises 4225137 (dec_true fact1005) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_true fact1010) (dec_true fact1012) (dec_true fact1011) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_true fact1017) (dec_true fact1018) (dec_true fact1019) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow571 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact1031, realises571⟩
-- 00000000011111100000001: sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness575 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact8, fact1040, fact11, fact13, fact1041, fact16, fact1042, fact19, fact1043, fact1044, fact1045, fact1046, fact25, fact27, fact1047⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises575 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  Core.mk_realises 4226560 (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact8) (dec_true fact1040) (dec_true fact11) (dec_true fact13) (dec_true fact1041) (dec_true fact16) (dec_true fact1042) (dec_false fact19) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact25) (dec_false fact27) (dec_true fact1047)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow575 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact30, realises575⟩
-- 00000000111111100000001: sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness576 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨Shared02.fact1026, Shared02.fact1030, Shared02.fact1011, Shared02.fact1032, Shared02.fact1005, Shared02.fact1033, Shared02.fact1023, Shared02.fact976, Shared02.fact1019, fact964, Shared02.fact988, Shared02.fact1001, Shared02.fact996, Shared02.fact1013, fact970, Shared02.fact990, Shared02.fact1015, Shared02.fact1036, Shared02.fact1007, Shared02.fact1004, Shared02.fact1009, Shared02.fact1022, Shared02.fact984⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises576 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  Core.mk_realises 4226816 (dec_false Shared02.fact1026) (dec_false Shared02.fact1030) (dec_false Shared02.fact1011) (dec_false Shared02.fact1032) (dec_false Shared02.fact1005) (dec_false Shared02.fact1033) (dec_false Shared02.fact1023) (dec_false Shared02.fact976) (dec_true Shared02.fact1019) (dec_true fact964) (dec_true Shared02.fact988) (dec_true Shared02.fact1001) (dec_true Shared02.fact996) (dec_true Shared02.fact1013) (dec_true fact970) (dec_false Shared02.fact990) (dec_false Shared02.fact1015) (dec_false Shared02.fact1036) (dec_false Shared02.fact1007) (dec_false Shared02.fact1004) (dec_false Shared02.fact1009) (dec_false Shared02.fact1022) (dec_true Shared02.fact984)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow576 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, Shared02.fact1029, realises576⟩
-- 00000000001101010000001: closed-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness619 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises619 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  Core.mk_realises 4238336 (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_true fact1058) (dec_true fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow619 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1071, realises619⟩
-- 00000000000101110000001: sum(omega-one, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness635 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises635 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  Core.mk_realises 4253696 (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow635 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1095, realises635⟩
-- 10000000000101110000001: closed-extension(sum(omega-one, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness636 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1096, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises636 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  Core.mk_realises 4253697 (dec_true fact1096) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110) (dec_true fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow636 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1120, realises636⟩
-- 00001000000101110000001: sum(omega-one, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness637 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises637 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  Core.mk_realises 4253712 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow637 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253712 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1144, realises637⟩
-- 10001000000101110000001: sum(omega-one, open-extension(cofinite-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness638 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ)))) := ⟨fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises638 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  Core.mk_realises 4253713 (dec_true fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_false fact1157) (dec_true fact1158) (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow638 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253713 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℝ))), inferInstance, fact1168, realises638⟩
-- 11001000000101110000001: sum(omega-one, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness639 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ))) := ⟨fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises639 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  Core.mk_realises 4253715 (dec_true fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow639 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253715 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℝ)), inferInstance, fact1192, realises639⟩
-- 00001110000101110000001: sum(omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness640 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises640 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  Core.mk_realises 4253808 (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_true fact1197) (dec_true fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_true fact1204) (dec_false fact1205) (dec_true fact1206) (dec_true fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow640 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1216, realises640⟩
-- 00000000011101110000001: sum(discrete-reals, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness644 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises644 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  Core.mk_realises 4255232 (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_true fact1227) (dec_true fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow644 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1240, realises644⟩
-- 00000000111101110000001: sum(discrete-reals, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness645 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1251, fact1252, fact1253, fact1254, fact1255, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises645 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  Core.mk_realises 4255488 (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow645 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1266, realises645⟩
-- 00001110111101110000001: sum(discrete-reals, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness646 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises646 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  Core.mk_realises 4255600 (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_true fact1272) (dec_true fact1273) (dec_false fact1274) (dec_true fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow646 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1290, realises646⟩
-- 00000000011111110000001: sum(either-or, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness656 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises656 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  Core.mk_realises 4259328 (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_true fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow656 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1314, realises656⟩
-- 00000000111111110000001: sum(either-or, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness657 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises657 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  Core.mk_realises 4259584 (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_true fact1324) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow657 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1338, realises657⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_true fact1344) (dec_true fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_true fact1350) (dec_true fact1351) (dec_true fact1352) (dec_true fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1362, realises658⟩
-- 00000000011111111000001: product(closed-ray-omega-one, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness667 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨Shared03.fact481, Shared03.fact483, Shared03.fact476, Shared03.fact484, Shared03.fact473, Shared03.fact485, Shared03.fact480, Shared03.fact465, Shared03.fact478, fact317, Shared03.fact467, Shared03.fact471, Shared03.fact470, Shared03.fact477, fact327, Shared03.fact469, Shared03.fact468, Shared03.fact486, Shared03.fact474, Shared03.fact472, Shared03.fact475, Shared03.fact479, Shared03.fact466⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises667 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  Core.mk_realises 4324864 (dec_false Shared03.fact481) (dec_false Shared03.fact483) (dec_false Shared03.fact476) (dec_false Shared03.fact484) (dec_false Shared03.fact473) (dec_false Shared03.fact485) (dec_false Shared03.fact480) (dec_false Shared03.fact465) (dec_false Shared03.fact478) (dec_true fact317) (dec_true Shared03.fact467) (dec_true Shared03.fact471) (dec_true Shared03.fact470) (dec_true Shared03.fact477) (dec_true fact327) (dec_true Shared03.fact469) (dec_true Shared03.fact468) (dec_false Shared03.fact486) (dec_false Shared03.fact474) (dec_false Shared03.fact472) (dec_false Shared03.fact475) (dec_false Shared03.fact479) (dec_true Shared03.fact466)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow667 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, Shared03.fact482, realises667⟩
-- 00000000111111111000001: sum(omega-one-succ-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness668 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared00.fact1085, Shared00.fact1087, Shared00.fact1079, Shared00.fact1088, Shared00.fact1076, Shared00.fact1089, Shared00.fact1084, Shared00.fact1064, Shared00.fact1082, fact1250, Shared00.fact1069, Shared00.fact1074, Shared00.fact1073, Shared00.fact1080, fact1256, Shared00.fact1071, fact1363, Shared00.fact1090, Shared00.fact1077, Shared00.fact1075, Shared00.fact1078, Shared00.fact1083, Shared00.fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises668 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  Core.mk_realises 4325120 (dec_false Shared00.fact1085) (dec_false Shared00.fact1087) (dec_false Shared00.fact1079) (dec_false Shared00.fact1088) (dec_false Shared00.fact1076) (dec_false Shared00.fact1089) (dec_false Shared00.fact1084) (dec_false Shared00.fact1064) (dec_true Shared00.fact1082) (dec_true fact1250) (dec_true Shared00.fact1069) (dec_true Shared00.fact1074) (dec_true Shared00.fact1073) (dec_true Shared00.fact1080) (dec_true fact1256) (dec_true Shared00.fact1071) (dec_true fact1363) (dec_false Shared00.fact1090) (dec_false Shared00.fact1077) (dec_false Shared00.fact1075) (dec_false Shared00.fact1078) (dec_false Shared00.fact1083) (dec_true Shared00.fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow668 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared00.fact1086, realises668⟩
-- 00001110111111111000001: omega-one-succ-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness669 : (¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T1Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (CompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneSuccScottSpace) := ⟨Shared03.fact298, Shared03.fact300, Shared03.fact295, Shared03.fact301, Shared03.fact284, Shared03.fact286, Shared03.fact285, Shared03.fact280, Shared03.fact296, Shared03.fact281, Shared03.fact282, Shared03.fact292, Shared03.fact290, Shared03.fact283, Shared03.fact291, Shared03.fact289, Shared03.fact288, Shared03.fact303, Shared03.fact294, Shared03.fact293, Shared03.fact279, Shared03.fact297, Shared03.fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises669 : Core.studyRow (TopologyByExample.OmegaOneSuccScottSpace) = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  Core.mk_realises 4325232 (dec_false Shared03.fact298) (dec_false Shared03.fact300) (dec_false Shared03.fact295) (dec_false Shared03.fact301) (dec_true Shared03.fact284) (dec_true Shared03.fact286) (dec_true Shared03.fact285) (dec_false Shared03.fact280) (dec_true Shared03.fact296) (dec_true Shared03.fact281) (dec_true Shared03.fact282) (dec_true Shared03.fact292) (dec_true Shared03.fact290) (dec_true Shared03.fact283) (dec_true Shared03.fact291) (dec_true Shared03.fact289) (dec_true Shared03.fact288) (dec_false Shared03.fact303) (dec_false Shared03.fact294) (dec_false Shared03.fact293) (dec_false Shared03.fact279) (dec_false Shared03.fact297) (dec_true Shared03.fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow669 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneSuccScottSpace), inferInstance, Shared03.fact299, realises669⟩
-- 00000000000101100000101: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness780 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises780 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  Core.mk_realises 5269504 (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_false fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow780 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269504 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1387, realises780⟩
-- 10000000000101100000101: sum(omega-one, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness781 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises781 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  Core.mk_realises 5269505 (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_false fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow781 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269505 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1411, realises781⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_true fact1434)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1435, realises784⟩
-- 10001110000101100000101: product(omega-one, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness785 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1436, fact1438, fact1439, fact1440, fact1441, fact1443, fact1442, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises785 : Core.studyRow ((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  Core.mk_realises 5269617 (dec_true fact1436) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1443) (dec_true fact1442) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_true fact1459)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow785 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269617 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1460, realises785⟩
-- 00000000000101110000101: sum(omega-one, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness849 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises849 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  Core.mk_realises 5302272 (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_true fact1483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow849 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302272 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1484, realises849⟩
-- 10000000000101110000101: sum(omega-one, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness850 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises850 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  Core.mk_realises 5302273 (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_true fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow850 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302273 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1508, realises850⟩
-- 00001000000101110000101: closed-extension(sum(omega-one, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness851 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1509, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises851 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  Core.mk_realises 5302288 (dec_false fact1509) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_false fact1522) (dec_true fact1523) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_true fact1530) (dec_false fact1531) (dec_true fact1532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow851 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1533, realises851⟩
-- 10001000000101110000101: closed-extension(sum(omega-one, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness852 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1534, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises852 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  Core.mk_realises 5302289 (dec_true fact1534) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_true fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow852 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302289 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OmegaOne) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1558, realises852⟩
-- 00001110000101110000101: sum(omega-one, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness853 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises853 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  Core.mk_realises 5302384 (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow853 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1582, realises853⟩
-- 10001110000101110000101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness854 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Countable (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises854 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  Core.mk_realises 5302385 (dec_true fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_true fact1603) (dec_false fact1604) (dec_true fact1605)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow854 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, fact1606, realises854⟩
-- 10000000000111110000101: open-extension(sum(omega-one, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness864 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1607, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises864 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  Core.mk_realises 5306369 (dec_true fact1607) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow864 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1631, realises864⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
