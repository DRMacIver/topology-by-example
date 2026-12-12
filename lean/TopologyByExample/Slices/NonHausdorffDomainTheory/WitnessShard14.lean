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
import TopologyByExample.Spaces.Circle
import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 14 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private noncomputable abbrev sp3 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp4 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))
private noncomputable abbrev sp16 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp18 := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp19 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp20 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp24 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp26 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp29 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp35 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp37 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp40 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))
private noncomputable abbrev sp41 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp42 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))
private noncomputable abbrev sp44 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp45 := (Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp46 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp47 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp48 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp49 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := (TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp52 := (Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp53 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp54 := (Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp55 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp56 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp59 := TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp60 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp61 := (TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp63 := (Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp64 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp66 := (Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp67 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp68 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp69 := (Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp70 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)
private noncomputable abbrev sp71 := (Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)
private noncomputable abbrev sp72 := (Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp73 := (Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp74 := (Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp75 := (Circle × Circle) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp76 := (Circle × Circle) ⊕ (CofiniteTopology ℝ)
private theorem fact0 : TotallySeparatedSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.totallySeparatedSpace
private theorem fact1 : T2Space TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact2 : T1Space TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact3 : TopologyByExample.TDSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact4 : TopologyByExample.TDSpace (sp30) :=
  propLogic37 _ _ _ fact3 Shared03.fact858 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact5 : ¬(T1Space (sp30)) :=
  propLogic36 _ _ _ Shared03.fact860 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact6 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact852 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact7 : ¬(T2Space (sp30)) :=
  propLogic36 _ _ _ Shared03.fact861 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact8 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact849 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact9 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact862 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact10 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact857 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact11 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic36 _ _ _ Shared03.fact840 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact855 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact841 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact843 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact15 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
private theorem fact16 : RegularSpace TopologyByExample.ThomasPlank :=
  propLogic6 _ _ _ fact1 fact15 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ThomasPlank)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.ThomasPlank :=
  propLogic6 _ _ _ fact16 fact15 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic37 _ _ _ fact18 Shared03.fact847 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact20 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_countablyParacompactSpace
private theorem fact21 : ¬(CountablyCompactSpace TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact22 : ¬(CompactSpace TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact21 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact23 : ¬(CompactSpace (sp30)) :=
  propLogic34 _ _ _ fact22 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact24 : LocallyCompactSpace (sp30) :=
  propLogic37 _ _ _ fact17 Shared03.fact853 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact25 : TotallyDisconnectedSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ThomasPlank)))
private theorem fact26 : ZeroDimensionalSpace TopologyByExample.ThomasPlank :=
  propLogic73 _ _ _ _ fact1 fact25 fact15 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact27 : PrespectralSpace TopologyByExample.ThomasPlank :=
  propLogic17 _ _ _ fact26 fact17 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact28 : PrespectralSpace (sp30) :=
  propLogic37 _ _ _ fact27 Shared03.fact846 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact29 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact30 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact854 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact31 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact863 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact32 : ¬(Finite (sp30)) :=
  propLogic36 _ _ _ Shared03.fact850 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact33 : ¬(Countable (sp30)) :=
  propLogic36 _ _ _ Shared03.fact848 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact34 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) := TopologyByExample.ThomasPlank.not_firstCountableTopology
private theorem fact35 : ¬(FirstCountableTopology (sp30)) :=
  propLogic34 _ _ _ fact34 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact36 : ¬(SecondCountableTopology TopologyByExample.ThomasPlank) :=
  propLogic23 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact37 : ¬(SecondCountableTopology (sp30)) :=
  propLogic34 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact38 : ¬(BaireSpace (sp30)) :=
  propLogic36 _ _ _ Shared03.fact842 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact39 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank := TopologyByExample.ThomasPlank.scatteredSpace
private theorem fact40 : T0Space TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact41 : T0Space (sp30) :=
  propLogic37 _ _ _ fact40 Shared03.fact859 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact42 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1132 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact43 : ¬(T1Space (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1134 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact44 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1123 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact45 : ¬(T2Space (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1136 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact46 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1118 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact47 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1137 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1131 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact49 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1102 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1126 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact51 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1105 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact52 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1108 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact53 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared00.fact1115 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact54 : CompactSpace (sp45) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared00.fact1112 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact55 : LocallyCompactSpace (Circle × Circle) :=
  propLogic85 _ _ Shared03.fact1777 Shared03.fact1777 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Circle)) (Y := (Circle)))
private theorem fact56 : LocallyCompactSpace (sp45) :=
  propLogic66 _ _ _ fact55 Shared00.fact1124 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition57 : Nonempty Circle := by
  have h107 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h107
private theorem fact58 : ¬(PrespectralSpace (Circle × Circle)) :=
  have _h108 : Nonempty Circle := condition57
  have _h109 : Nonempty Circle := condition57
  propLogic86 _ _ Shared00.fact9 («conditional_rule.product-compact-open-basis» (X := (Circle)) (Y := (Circle)))
private theorem fact59 : ¬(PrespectralSpace (sp45)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact60 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared00.fact1110 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact61 : ¬(TopologicalSpace.NoetherianSpace (Circle × Circle)) :=
  have _h116 : Nonempty Circle := condition57
  have _h117 : Nonempty Circle := condition57
  propLogic86 _ _ Shared00.fact28 («conditional_rule.product-noetherian» (X := (Circle)) (Y := (Circle)))
private theorem fact62 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact63 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1140 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact64 : ¬(Finite (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1120 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact65 : ¬(Countable (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1117 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact66 : ¬(FirstCountableTopology (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1121 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact67 : ¬(SecondCountableTopology (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1128 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact68 : ¬(BaireSpace (sp45)) :=
  propLogic12 _ _ _ Shared00.fact1107 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact69 : T0Space (sp45) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared00.fact1133 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact70 : TopologyByExample.TDSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact1805 Shared01.fact1010 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact71 : ¬(T1Space (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1014 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact72 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1003 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact73 : ¬(T2Space (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1016 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact74 : ¬(TopologyByExample.DSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact997 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact75 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1017 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact76 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1009 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact77 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic12 _ _ _ Shared01.fact972 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact78 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1007 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact79 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact979 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact80 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact982 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact81 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared01.fact992 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact82 : CompactSpace (sp53) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared01.fact987 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact83 : LocallyCompactSpace (sp53) :=
  propLogic66 _ _ _ fact55 Shared01.fact1004 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact84 : ¬(PrespectralSpace (sp53)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact85 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared01.fact985 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact86 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact87 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1020 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact88 : ¬(Finite (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1000 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact89 : ¬(Countable (sp53)) :=
  propLogic12 _ _ _ Shared01.fact996 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact90 : ¬(FirstCountableTopology (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1001 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact91 : ¬(SecondCountableTopology (sp53)) :=
  propLogic12 _ _ _ Shared01.fact1008 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact92 : ¬(BaireSpace (sp53)) :=
  propLogic12 _ _ _ Shared01.fact981 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact93 : T0Space (sp53) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared01.fact1012 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
private theorem fact94 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact948 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact95 : ¬(T1Space (sp52)) :=
  propLogic12 _ _ _ Shared03.fact951 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact96 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact942 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact97 : ¬(T2Space (sp52)) :=
  propLogic12 _ _ _ Shared03.fact953 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact98 : TopologyByExample.DSpace (sp52) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared03.fact938 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact99 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact954 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact100 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact947 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact101 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic12 _ _ _ Shared03.fact925 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact102 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact944 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact103 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact926 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact104 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact928 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact105 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared03.fact934 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact106 : CompactSpace (sp52) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared03.fact932 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact107 : LocallyCompactSpace (sp52) :=
  propLogic66 _ _ _ fact55 Shared03.fact943 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact108 : ¬(PrespectralSpace (sp52)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact109 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared03.fact930 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact111 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact957 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact112 : ¬(Finite (sp52)) :=
  propLogic12 _ _ _ Shared03.fact939 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact113 : ¬(Countable (sp52)) :=
  propLogic12 _ _ _ Shared03.fact936 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact114 : ¬(FirstCountableTopology (sp52)) :=
  propLogic12 _ _ _ Shared03.fact940 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact115 : ¬(SecondCountableTopology (sp52)) :=
  propLogic12 _ _ _ Shared03.fact946 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact116 : ¬(BaireSpace (sp52)) :=
  propLogic12 _ _ _ Shared03.fact927 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact117 : T0Space (sp52) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared03.fact949 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact118 : TopologyByExample.TDSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact812 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : T1Space (sp66) :=
  propLogic83 _ _ _ Shared02.fact1735 Shared03.fact351 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact808 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(T2Space (sp66)) :=
  propLogic38 _ _ _ Shared03.fact816 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact122 : TopologyByExample.DSpace (sp66) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact805 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact340 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact124 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact341 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic38 _ _ _ Shared03.fact265 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact332 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact271 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact128 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact270 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact301 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact130 : CompactSpace (sp66) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact289 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : LocallyCompactSpace (sp66) :=
  propLogic83 _ _ _ fact55 Shared03.fact300 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact132 : ¬(PrespectralSpace (sp66)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared02.fact700 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact820 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact136 : ¬(Finite (sp66)) :=
  propLogic38 _ _ _ Shared03.fact314 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(Countable (sp66)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact138 : ¬(FirstCountableTopology (sp66)) :=
  propLogic38 _ _ _ Shared03.fact264 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(SecondCountableTopology (sp66)) :=
  propLogic38 _ _ _ Shared03.fact336 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact140 : ¬(BaireSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact799 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : T0Space (sp66) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact352 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact142 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1676 («conditional_rule.sum-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(T1Space (sp27)) :=
  propLogic19 _ _ _ Shared00.fact537 («conditional_rule.sum-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic19 _ _ _ Shared00.fact530 («conditional_rule.sum-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : ¬(T2Space (sp27)) :=
  propLogic19 _ _ _ Shared00.fact538 («conditional_rule.sum-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic12 _ _ _ Shared02.fact1285 («conditional_rule.sum-d-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1672 («conditional_rule.sum-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1622 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic12 _ _ _ Shared02.fact1293 («conditional_rule.sum-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1629 («conditional_rule.sum-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1628 («conditional_rule.sum-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1626 («conditional_rule.sum-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(CompactSpace (sp27)) :=
  propLogic19 _ _ _ Shared02.fact200 («conditional_rule.sum-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1627 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(PrespectralSpace (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1640 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic12 _ _ _ Shared02.fact1273 («conditional_rule.sum-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic19 _ _ _ Shared02.fact213 («conditional_rule.sum-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact159 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic19 _ _ _ Shared00.fact540 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact160 : ¬(Finite (sp27)) :=
  propLogic19 _ _ _ Shared02.fact207 («conditional_rule.sum-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact161 : Countable (sp27) :=
  propLogic66 _ _ _ Shared03.fact1647 Shared02.fact1284 («conditional_rule.sum-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact162 : ¬(FirstCountableTopology (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1621 («conditional_rule.sum-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact163 : ¬(SecondCountableTopology (sp27)) :=
  propLogic19 _ _ _ Shared03.fact1667 («conditional_rule.sum-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact164 : ¬(BaireSpace (sp27)) :=
  propLogic19 _ _ _ Shared00.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact165 : T0Space (sp27) :=
  propLogic66 _ _ _ Shared03.fact1680 Shared02.fact1298 («conditional_rule.sum-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition166 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h327 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h329 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h329
private theorem fact168 : ¬(TopologyByExample.TDSpace (sp58)) :=
  have _h328 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h330 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1676 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact169 : ¬(T1Space (sp58)) :=
  have _h333 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h334 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared00.fact537 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact170 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h337 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h338 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic76 _ _ _ Shared00.fact530 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact171 : ¬(T2Space (sp58)) :=
  have _h341 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h342 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared00.fact538 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact172 : TopologyByExample.DSpace (sp58) :=
  propLogic17 _ _ _ Shared03.fact1833 Shared03.fact1663 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact173 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  have _h347 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h348 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic24 _ _ _ _ _ Shared03.fact1671 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact174 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  have _h351 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h352 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1672 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact175 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h355 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h356 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1622 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h359 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h360 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic77 _ _ _ _ _ Shared03.fact1837 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact177 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h363 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h364 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1629 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h367 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h368 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1628 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact179 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h371 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h372 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1626 («conditional_rule.product-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact180 : ¬(CompactSpace (sp58)) :=
  have _h375 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h376 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared02.fact200 («conditional_rule.product-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact181 : ¬(LocallyCompactSpace (sp58)) :=
  have _h379 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h380 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic76 _ _ _ Shared03.fact1627 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact182 : ¬(PrespectralSpace (sp58)) :=
  have _h383 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h384 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared03.fact1640 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact183 : ¬(TopologyByExample.CoherentSpace (sp58)) :=
  have _h387 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h388 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic16 _ _ _ _ _ Shared03.fact1826 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h391 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h392 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared02.fact213 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h395 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h396 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared00.fact540 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact186 : ¬(Finite (sp58)) :=
  have _h399 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h400 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic12 _ _ _ Shared02.fact207 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact187 : Countable (sp58) :=
  propLogic17 _ _ _ Shared03.fact1832 Shared03.fact1647 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact188 : ¬(FirstCountableTopology (sp58)) :=
  have _h405 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic21 _ _ Shared03.fact1621 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact189 : ¬(SecondCountableTopology (sp58)) :=
  have _h408 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic21 _ _ Shared03.fact1667 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact190 : ¬(BaireSpace (sp58)) :=
  have _h411 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h412 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  propLogic78 _ _ _ _ _ _ _ Shared00.fact522 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact191 : T0Space (sp58) :=
  propLogic17 _ _ _ Shared03.fact1839 Shared03.fact1680 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact192 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic14 _ _ fact142 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty (sp27) := by
  have h420 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h420
  have h419 : Nonempty (sp27) := inferInstance
  exact h419
private theorem fact194 : ¬(T1Space (sp11)) :=
  have _h421 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact195 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h424 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact196 : ¬(T2Space (sp11)) :=
  have _h427 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact197 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic14 _ _ fact146 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact198 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic14 _ _ fact147 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact199 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic14 _ _ fact148 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact200 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ fact149 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic14 _ _ fact150 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact202 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ fact151 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact203 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ fact152 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact204 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic14 _ _ fact153 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact205 : CompactSpace (sp11) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact206 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic14 _ _ fact155 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact207 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ fact156 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact208 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ fact157 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact209 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ fact158 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact210 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h456 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact211 : ¬(Finite (sp11)) :=
  propLogic14 _ _ fact160 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact212 : Countable (sp11) :=
  propLogic18 _ _ fact161 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact213 : ¬(FirstCountableTopology (sp11)) :=
  propLogic14 _ _ fact162 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact214 : ¬(SecondCountableTopology (sp11)) :=
  propLogic14 _ _ fact163 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact215 : ¬(BaireSpace (sp11)) :=
  propLogic14 _ _ fact164 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact216 : T0Space (sp11) :=
  propLogic18 _ _ fact165 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact217 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic14 _ _ fact168 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty (sp58) := by
  have h474 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  let : Nonempty TopologyByExample.TwoLimitSequence := h474
  have h475 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition167
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h475
  have h473 : Nonempty (sp58) := inferInstance
  exact h473
private theorem fact219 : ¬(T1Space (sp36)) :=
  have _h476 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h479 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact221 : ¬(T2Space (sp36)) :=
  have _h482 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact222 : TopologyByExample.DSpace (sp36) :=
  propLogic18 _ _ fact172 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact223 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic14 _ _ fact173 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact224 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ fact174 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact225 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ fact175 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact226 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic14 _ _ fact176 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ fact177 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ fact178 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact229 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic14 _ _ fact179 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact230 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact231 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic14 _ _ fact181 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact232 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ fact182 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact233 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic14 _ _ fact183 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ fact184 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h511 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact236 : ¬(Finite (sp36)) :=
  propLogic14 _ _ fact186 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact237 : Countable (sp36) :=
  propLogic18 _ _ fact187 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact238 : ¬(FirstCountableTopology (sp36)) :=
  propLogic14 _ _ fact188 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact239 : ¬(SecondCountableTopology (sp36)) :=
  propLogic14 _ _ fact189 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact240 : ¬(BaireSpace (sp36)) :=
  propLogic14 _ _ fact190 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact241 : T0Space (sp36) :=
  propLogic18 _ _ fact191 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact242 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact243 : ¬(T1Space (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact245 : ¬(T2Space (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact246 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1708 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1711 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic12 _ _ _ fact248 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact250 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic37 _ _ _ Shared03.fact1358 Shared01.fact1208 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact251 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact1724 fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact252 : ¬(CompactSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1719 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact253 : LocallyCompactSpace (sp40) :=
  propLogic37 _ _ _ Shared03.fact1357 Shared01.fact1218 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact254 : LocallyCompactSpace (sp13) :=
  propLogic66 _ _ _ Shared03.fact1723 fact253 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact255 : ¬(PrespectralSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact258 : ¬(Finite (sp13)) :=
  propLogic19 _ _ _ Shared02.fact1331 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact259 : ¬(Countable (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1707 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact260 : ¬(BaireSpace (sp13)) :=
  propLogic19 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp40)))
private theorem fact261 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic14 _ _ fact242 («conditional_rule.open-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty TopologyByExample.RealScottSpace := by
  have h567 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty (sp13) := by
  have h568 : Nonempty TopologyByExample.RealScottSpace := condition262
  let : Nonempty TopologyByExample.RealScottSpace := h568
  have h566 : Nonempty (sp13) := inferInstance
  exact h566
private theorem fact264 : ¬(T1Space (sp2)) :=
  have _h569 : Nonempty (sp13) := condition263
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp13)))
private theorem fact265 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h572 : Nonempty (sp13) := condition263
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp13)))
private theorem fact266 : ¬(T2Space (sp2)) :=
  have _h575 : Nonempty (sp13) := condition263
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp13)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic14 _ _ fact246 («conditional_rule.open-extension-alexandrov» (X := (sp13)))
private theorem fact268 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic14 _ _ fact247 («conditional_rule.open-extension-b-space» (X := (sp13)))
private theorem fact269 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic14 _ _ fact249 («conditional_rule.open-extension-c-space» (X := (sp13)))
private theorem fact270 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic18 _ _ fact251 («conditional_rule.open-extension-core-compact» (X := (sp13)))
private theorem fact271 : LocallyCompactSpace (sp2) :=
  propLogic18 _ _ fact254 («conditional_rule.open-extension-locally-compact» (X := (sp13)))
private theorem fact272 : ¬(PrespectralSpace (sp2)) :=
  propLogic14 _ _ fact255 («conditional_rule.open-extension-compact-open-basis» (X := (sp13)))
private theorem fact273 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic14 _ _ fact256 («conditional_rule.open-extension-noetherian» (X := (sp13)))
private theorem fact274 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h592 : Nonempty (sp13) := condition263
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact275 : ¬(Finite (sp2)) :=
  propLogic14 _ _ fact258 («conditional_rule.open-extension-finite» (X := (sp13)))
private theorem fact276 : ¬(Countable (sp2)) :=
  propLogic14 _ _ fact259 («conditional_rule.open-extension-countable» (X := (sp13)))
private theorem fact277 : ¬(BaireSpace (sp2)) :=
  propLogic14 _ _ fact260 («conditional_rule.open-extension-baire» (X := (sp13)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact279 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic12 _ _ _ fact278 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact280 : ¬(T1Space (sp15)) :=
  propLogic19 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact281 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact282 : ¬(T2Space (sp15)) :=
  propLogic19 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact283 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact284 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact285 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact286 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact287 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ _ fact286 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact288 : TopologyByExample.ScottTopologySpace (sp15) :=
  propLogic66 _ _ _ Shared03.fact685 Shared03.fact1697 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic34 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact290 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic12 _ _ _ fact289 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact291 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic12 _ _ _ fact248 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact292 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic66 _ _ _ Shared03.fact100 fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact293 : ¬(CompactSpace (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1204 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact294 : ¬(CompactSpace (sp15)) :=
  propLogic12 _ _ _ fact293 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact295 : LocallyCompactSpace (sp15) :=
  propLogic66 _ _ _ Shared03.fact99 fact253 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact296 : PrespectralSpace (sp40) :=
  propLogic37 _ _ _ Shared03.fact1355 Shared01.fact1206 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact297 : PrespectralSpace (sp15) :=
  propLogic66 _ _ _ Shared03.fact682 fact296 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact298 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic12 _ _ _ Shared03.fact1688 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact299 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1220 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact300 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic12 _ _ _ fact299 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact301 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact302 : ¬(Finite (sp15)) :=
  propLogic19 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact303 : ¬(Countable (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1210 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact304 : ¬(Countable (sp15)) :=
  propLogic12 _ _ _ fact303 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact305 : FirstCountableTopology (sp15) :=
  propLogic66 _ _ _ Shared03.fact117 Shared03.fact1692 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact306 : ¬(SecondCountableTopology (sp15)) :=
  propLogic12 _ _ _ Shared03.fact1700 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact307 : ¬(BaireSpace (sp15)) :=
  propLogic19 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact308 : T0Space (sp15) :=
  propLogic66 _ _ _ Shared03.fact133 Shared03.fact1704 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp40)))
private theorem fact309 : TopologyByExample.TDSpace (sp38) :=
  propLogic66 _ _ _ Shared03.fact1805 Shared02.fact965 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact310 : ¬(T1Space (sp38)) :=
  propLogic12 _ _ _ Shared02.fact967 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact958 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact312 : ¬(T2Space (sp38)) :=
  propLogic12 _ _ _ Shared02.fact968 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact954 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact969 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact962 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact316 : ¬(AlexandrovDiscrete (Circle × Circle)) :=
  have _h678 : Nonempty Circle := condition57
  have _h679 : Nonempty Circle := condition57
  propLogic86 _ _ Shared00.fact5 («conditional_rule.product-alexandrov» (X := (Circle)) (Y := (Circle)))
private theorem fact317 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic19 _ _ _ fact316 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact960 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(TopologyByExample.BSpace (Circle × Circle)) :=
  have _h686 : Nonempty Circle := condition57
  have _h687 : Nonempty Circle := condition57
  propLogic86 _ _ Shared00.fact10 («conditional_rule.product-b-space» (X := (Circle)) (Y := (Circle)))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic19 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(TopologyByExample.CSpace (Circle × Circle)) :=
  have _h692 : Nonempty Circle := condition57
  have _h693 : Nonempty Circle := condition57
  propLogic86 _ _ Shared00.fact15 («conditional_rule.product-c-space» (X := (Circle)) (Y := (Circle)))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic19 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared02.fact952 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact324 : CompactSpace (sp38) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared02.fact947 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : LocallyCompactSpace (sp38) :=
  propLogic66 _ _ _ fact55 Shared02.fact959 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact326 : ¬(PrespectralSpace (sp38)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared02.fact945 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact970 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact330 : ¬(Finite (sp38)) :=
  propLogic12 _ _ _ Shared02.fact955 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(Countable (sp38)) :=
  propLogic12 _ _ _ Shared02.fact953 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact332 : FirstCountableTopology (sp38) :=
  propLogic66 _ _ _ Shared03.fact1797 Shared02.fact957 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : ¬(SecondCountableTopology (sp38)) :=
  propLogic12 _ _ _ Shared02.fact961 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact334 : ¬(BaireSpace (sp38)) :=
  propLogic12 _ _ _ Shared02.fact940 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : T0Space (sp38) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared02.fact966 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact336 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1547 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact337 : ¬(T1Space (sp56)) :=
  propLogic35 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact338 : ¬(T1Space (sp41)) :=
  propLogic36 _ _ _ fact337 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic35 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact340 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic36 _ _ _ fact339 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact341 : ¬(T2Space (sp56)) :=
  propLogic35 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact342 : ¬(T2Space (sp41)) :=
  propLogic36 _ _ _ fact341 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact343 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1541 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1549 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1546 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1526 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact347 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact1284 Shared02.fact1544 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1529 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1531 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact350 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact1030 Shared02.fact1540 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact351 : ¬(CompactSpace (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1264 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact352 : LocallyCompactSpace (sp41) :=
  propLogic37 _ _ _ Shared03.fact1029 Shared02.fact1543 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact353 : PrespectralSpace (sp41) :=
  propLogic37 _ _ _ Shared02.fact526 Shared02.fact1537 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact354 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic37 _ _ _ Shared02.fact520 Shared02.fact1533 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1277 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic35 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact357 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic36 _ _ _ fact356 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact358 : ¬(Finite (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1263 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact359 : ¬(Countable (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1032 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact360 : FirstCountableTopology (sp41) :=
  propLogic37 _ _ _ Shared03.fact1044 Shared02.fact1542 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact361 : ¬(SecondCountableTopology (sp41)) :=
  propLogic34 _ _ _ Shared03.fact1047 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact362 : ¬(BaireSpace (sp41)) :=
  propLogic36 _ _ _ Shared02.fact1530 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact363 : T0Space (sp41) :=
  propLogic37 _ _ _ Shared03.fact1050 Shared02.fact1548 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact364 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1732 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact365 : ¬(T1Space (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact367 : ¬(T2Space (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact368 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1708 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1711 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic38 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic36 _ _ _ fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact297 Shared03.fact1358 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact373 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic37 _ _ _ Shared03.fact1724 fact372 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact374 : ¬(CompactSpace (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1719 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact375 : LocallyCompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact296 Shared03.fact1357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact376 : LocallyCompactSpace (sp22) :=
  propLogic37 _ _ _ Shared03.fact1723 fact375 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact377 : ¬(PrespectralSpace (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact380 : ¬(Finite (sp22)) :=
  propLogic34 _ _ _ Shared02.fact1331 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact381 : ¬(Countable (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1707 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact382 : ¬(BaireSpace (sp22)) :=
  propLogic34 _ _ _ Shared03.fact1713 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp57)))
private theorem fact383 : TopologyByExample.TDSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact1805 Shared02.fact996 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact384 : ¬(T1Space (sp44)) :=
  propLogic12 _ _ _ Shared02.fact998 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact990 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact386 : ¬(T2Space (sp44)) :=
  propLogic12 _ _ _ Shared02.fact999 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact387 : TopologyByExample.DSpace (sp44) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared02.fact986 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact388 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact389 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact995 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact390 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic12 _ _ _ Shared02.fact973 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact993 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact974 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact393 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact980 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact394 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared02.fact984 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact395 : CompactSpace (sp44) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared02.fact982 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact396 : LocallyCompactSpace (sp44) :=
  propLogic66 _ _ _ fact55 Shared02.fact991 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact397 : ¬(PrespectralSpace (sp44)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact398 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact992 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact1002 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact401 : ¬(Finite (sp44)) :=
  propLogic12 _ _ _ Shared02.fact987 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact402 : ¬(Countable (sp44)) :=
  propLogic19 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact403 : FirstCountableTopology (sp44) :=
  propLogic66 _ _ _ Shared03.fact1797 Shared02.fact988 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact404 : SecondCountableTopology (Circle × Circle) :=
  propLogic85 _ _ Shared00.fact27 Shared00.fact27 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (Circle)))
private theorem fact405 : SecondCountableTopology (sp44) :=
  propLogic66 _ _ _ fact404 Shared02.fact994 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact406 : ¬(BaireSpace (sp44)) :=
  propLogic12 _ _ _ Shared02.fact979 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact407 : T0Space (sp44) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared02.fact997 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact408 : TopologyByExample.TDSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact1805 Shared03.fact1307 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact409 : T1Space (sp46) :=
  propLogic66 _ _ _ Shared02.fact1735 Shared03.fact1311 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact410 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : ¬(T2Space (sp46)) :=
  propLogic12 _ _ _ Shared00.fact1025 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : TopologyByExample.DSpace (sp46) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared03.fact1302 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact738 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact414 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact726 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic12 _ _ _ Shared00.fact680 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact720 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact684 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact693 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact419 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared03.fact1299 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact420 : CompactSpace (sp46) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared03.fact1297 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact421 : LocallyCompactSpace (sp46) :=
  propLogic66 _ _ _ fact55 Shared00.fact1023 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : ¬(PrespectralSpace (sp46)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact423 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact696 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact717 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact1026 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact426 : ¬(Finite (sp46)) :=
  propLogic12 _ _ _ Shared00.fact706 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact427 : ¬(Countable (sp46)) :=
  propLogic12 _ _ _ Shared00.fact699 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact428 : FirstCountableTopology (sp46) :=
  propLogic66 _ _ _ Shared03.fact1797 Shared03.fact1304 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : SecondCountableTopology (sp46) :=
  propLogic66 _ _ _ fact404 Shared00.fact722 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : ¬(BaireSpace (sp46)) :=
  propLogic12 _ _ _ Shared00.fact691 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact431 : T0Space (sp46) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared03.fact1309 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ fact364 («conditional_rule.open-extension-t-d» (X := (sp22)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition433 : Nonempty (sp22) := by
  have h918 : Nonempty TopologyByExample.RealScottSpace := condition262
  let : Nonempty TopologyByExample.RealScottSpace := h918
  have h917 : Nonempty (sp22) := inferInstance
  exact h917
private theorem fact434 : ¬(T1Space (sp9)) :=
  have _h919 : Nonempty (sp22) := condition433
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact435 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h922 : Nonempty (sp22) := condition433
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact436 : ¬(T2Space (sp9)) :=
  have _h925 : Nonempty (sp22) := condition433
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact437 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ fact368 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ fact369 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact439 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ fact371 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact440 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic18 _ _ fact373 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact441 : LocallyCompactSpace (sp9) :=
  propLogic18 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact442 : ¬(PrespectralSpace (sp9)) :=
  propLogic14 _ _ fact377 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic14 _ _ fact378 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h942 : Nonempty (sp22) := condition433
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact445 : ¬(Finite (sp9)) :=
  propLogic14 _ _ fact380 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact446 : ¬(Countable (sp9)) :=
  propLogic14 _ _ fact381 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact447 : ¬(BaireSpace (sp9)) :=
  propLogic14 _ _ fact382 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact448 : ¬(T1Space (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1335 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1332 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact450 : ¬(T2Space (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1336 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1337 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact453 : ¬(Finite (sp51)) :=
  propLogic35 _ _ _ Shared02.fact1331 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact454 : ¬(Countable (sp51)) :=
  propLogic35 _ _ _ Shared03.fact1707 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact455 : TopologyByExample.TDSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact138 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact456 : ¬(T1Space (sp73)) :=
  propLogic38 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact458 : ¬(T2Space (sp73)) :=
  propLogic38 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact459 : ¬(TopologyByExample.DSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact462 : ¬(AlexandrovDiscrete (sp73)) :=
  propLogic35 _ _ _ fact316 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (Circle × Circle)) :=
  have _h982 : Nonempty Circle := condition57
  have _h983 : Nonempty Circle := condition57
  propLogic112 _ _ _ Shared00.fact29 («conditional_rule.product-scott-transfers» (X := (Circle)) (Y := (Circle)))
private theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (sp73)) :=
  propLogic35 _ _ _ fact463 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp73)) :=
  propLogic35 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp73)) :=
  propLogic35 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact467 : TopologyByExample.CoreCompactSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact100 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact468 : CompactSpace (sp73) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact291 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact469 : LocallyCompactSpace (sp73) :=
  propLogic83 _ _ _ fact55 Shared03.fact99 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact470 : ¬(PrespectralSpace (sp73)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact471 : TopologyByExample.CoherentSpace (sp73) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared03.fact681 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp73)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact474 : ¬(Finite (sp73)) :=
  propLogic38 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact475 : ¬(Countable (sp73)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact476 : FirstCountableTopology (sp73) :=
  propLogic83 _ _ _ Shared03.fact1797 Shared03.fact117 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact477 : SecondCountableTopology (sp73) :=
  propLogic83 _ _ _ fact404 Shared03.fact130 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact478 : ¬(BaireSpace (sp73)) :=
  propLogic38 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact479 : T0Space (sp73) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact133 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact480 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact250 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(T1Space (sp49)) :=
  propLogic12 _ _ _ Shared01.fact938 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact936 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : ¬(T2Space (sp49)) :=
  propLogic12 _ _ _ Shared01.fact939 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : TopologyByExample.DSpace (sp49) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared03.fact220 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact260 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic12 _ _ _ Shared03.fact246 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic12 _ _ _ Shared01.fact368 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact417 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact375 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact379 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared03.fact211 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : CompactSpace (sp49) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared01.fact386 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact493 : LocallyCompactSpace (sp49) :=
  propLogic66 _ _ _ fact55 Shared01.fact937 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(PrespectralSpace (sp49)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared01.fact933 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact940 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(Finite (sp49)) :=
  propLogic12 _ _ _ Shared01.fact404 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(Countable (sp49)) :=
  propLogic19 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : FirstCountableTopology (sp49) :=
  propLogic66 _ _ _ Shared03.fact1797 Shared03.fact230 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : SecondCountableTopology (sp49) :=
  propLogic66 _ _ _ fact404 Shared03.fact239 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(BaireSpace (sp49)) :=
  propLogic12 _ _ _ Shared01.fact931 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : T0Space (sp49) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared03.fact255 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologyByExample.TDSpace (sp75) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact744 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact505 : T1Space (sp75) :=
  propLogic83 _ _ _ Shared02.fact1735 Shared03.fact217 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact506 : ¬(TopologyByExample.KCSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact507 : ¬(T2Space (sp75)) :=
  propLogic38 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact508 : TopologyByExample.DSpace (sp75) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact218 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact509 : ¬(TopologyByExample.WellFilteredSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact511 : ¬(AlexandrovDiscrete (sp75)) :=
  propLogic38 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact512 : ¬(TopologyByExample.ScottTopologySpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp75) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact206 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact516 : CompactSpace (sp75) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact931 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact517 : LocallyCompactSpace (sp75) :=
  propLogic83 _ _ _ fact55 Shared03.fact205 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact518 : ¬(PrespectralSpace (sp75)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact519 : TopologyByExample.CoherentSpace (sp75) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared03.fact727 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace (sp75)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact521 : ¬(ZeroDimensionalSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact522 : ¬(Finite (sp75)) :=
  propLogic38 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact523 : ¬(Countable (sp75)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact524 : FirstCountableTopology (sp75) :=
  propLogic83 _ _ _ Shared03.fact1797 Shared03.fact226 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact525 : SecondCountableTopology (sp75) :=
  propLogic83 _ _ _ fact404 Shared03.fact225 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact526 : ¬(BaireSpace (sp75)) :=
  propLogic38 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact527 : T0Space (sp75) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact253 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℕ)))
private theorem fact528 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic14 _ _ Shared03.fact1733 («conditional_rule.open-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition529 : Nonempty (sp51) := by
  have h1116 : Nonempty TopologyByExample.RealScottSpace := condition262
  let : Nonempty TopologyByExample.RealScottSpace := h1116
  have h1115 : Nonempty (sp51) := inferInstance
  exact h1115
private theorem fact530 : ¬(T1Space (sp33)) :=
  have _h1117 : Nonempty (sp51) := condition529
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp51)))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1120 : Nonempty (sp51) := condition529
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp51)))
private theorem fact532 : ¬(T2Space (sp33)) :=
  have _h1123 : Nonempty (sp51) := condition529
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp51)))
private theorem fact533 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ Shared03.fact1709 («conditional_rule.open-extension-alexandrov» (X := (sp51)))
private theorem fact534 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ Shared03.fact1712 («conditional_rule.open-extension-b-space» (X := (sp51)))
private theorem fact535 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ Shared03.fact1715 («conditional_rule.open-extension-c-space» (X := (sp51)))
private theorem fact536 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic18 _ _ Shared03.fact1725 («conditional_rule.open-extension-core-compact» (X := (sp51)))
private theorem fact537 : LocallyCompactSpace (sp33) :=
  propLogic18 _ _ Shared03.fact1728 («conditional_rule.open-extension-locally-compact» (X := (sp51)))
private theorem fact538 : ¬(PrespectralSpace (sp33)) :=
  propLogic14 _ _ Shared03.fact1721 («conditional_rule.open-extension-compact-open-basis» (X := (sp51)))
private theorem fact539 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic14 _ _ fact451 («conditional_rule.open-extension-noetherian» (X := (sp51)))
private theorem fact540 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1140 : Nonempty (sp51) := condition529
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact541 : ¬(Finite (sp33)) :=
  propLogic14 _ _ fact453 («conditional_rule.open-extension-finite» (X := (sp51)))
private theorem fact542 : ¬(Countable (sp33)) :=
  propLogic14 _ _ fact454 («conditional_rule.open-extension-countable» (X := (sp51)))
private theorem fact543 : ¬(BaireSpace (sp33)) :=
  propLogic14 _ _ Shared03.fact1714 («conditional_rule.open-extension-baire» (X := (sp51)))
private theorem fact544 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact545 : ¬(T1Space (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact547 : ¬(T2Space (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact548 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1285 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact549 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic36 _ _ _ fact548 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact550 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1302 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact551 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic36 _ _ _ fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact552 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1295 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact553 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic36 _ _ _ fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact554 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact555 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1293 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic36 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact557 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1269 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic36 _ _ _ fact557 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact559 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1271 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic36 _ _ _ fact559 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact1325 Shared02.fact1280 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact210 fact561 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact563 : ¬(CompactSpace (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1321 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(CompactSpace (sp6)) :=
  propLogic36 _ _ _ fact563 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact565 : LocallyCompactSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact1324 Shared02.fact1291 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : LocallyCompactSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact209 fact565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact567 : PrespectralSpace (sp37) :=
  propLogic66 _ _ _ Shared03.fact1353 Shared02.fact1277 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : PrespectralSpace (sp6) :=
  propLogic37 _ _ _ Shared03.fact1426 fact567 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact569 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1273 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic36 _ _ _ fact569 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact571 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1332 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic36 _ _ _ fact571 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact573 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact574 : ¬(Finite (sp6)) :=
  propLogic34 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact575 : Countable (sp37) :=
  propLogic66 _ _ _ Shared03.fact1327 Shared02.fact1284 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : Countable (sp6) :=
  propLogic37 _ _ _ Shared03.fact227 fact575 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact577 : FirstCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared03.fact1362 Shared02.fact1287 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact578 : FirstCountableTopology (sp6) :=
  propLogic37 _ _ _ Shared03.fact229 fact577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact579 : SecondCountableTopology (sp37) :=
  propLogic66 _ _ _ Shared03.fact1376 Shared02.fact1294 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : SecondCountableTopology (sp6) :=
  propLogic37 _ _ _ Shared03.fact228 fact579 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact581 : ¬(BaireSpace (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1270 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : ¬(BaireSpace (sp6)) :=
  propLogic36 _ _ _ fact581 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact583 : T0Space (sp37) :=
  propLogic66 _ _ _ Shared03.fact1338 Shared02.fact1298 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : T0Space (sp6) :=
  propLogic37 _ _ _ Shared03.fact254 fact583 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp37)))
private theorem fact585 : TopologyByExample.TDSpace (sp37) :=
  propLogic66 _ _ _ Shared02.fact571 Shared02.fact1296 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(T1Space (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1383 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : ¬(T2Space (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1388 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic12 _ _ _ Shared02.fact1265 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact590 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(Finite (sp37)) :=
  propLogic19 _ _ _ Shared03.fact1360 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic12 _ _ _ fact592 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact594 : ¬(T1Space (sp4)) :=
  propLogic19 _ _ _ Shared03.fact686 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact684 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact596 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ Shared03.fact687 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact597 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact109 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact134 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact135 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact601 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ _ fact600 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact602 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact771 Shared03.fact1488 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact603 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact685 fact602 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact604 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic12 _ _ _ fact604 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact607 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic12 _ _ _ fact606 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact608 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact1358 Shared03.fact1472 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact609 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact100 fact608 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact610 : ¬(CompactSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact1467 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact611 : ¬(CompactSpace (sp4)) :=
  propLogic12 _ _ _ fact610 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact612 : LocallyCompactSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact1357 Shared03.fact1482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact613 : LocallyCompactSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact99 fact612 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact614 : PrespectralSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact1355 Shared03.fact1470 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact615 : PrespectralSpace (sp4) :=
  propLogic66 _ _ _ Shared03.fact682 fact614 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact616 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact1465 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact617 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic12 _ _ _ fact616 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic36 _ _ _ Shared03.fact1484 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic12 _ _ _ fact618 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact620 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact689 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact621 : ¬(Finite (sp4)) :=
  propLogic19 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact622 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
private theorem fact623 : Countable (sp17) :=
  propLogic37 _ _ _ fact622 Shared03.fact1475 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact624 : Countable (sp4) :=
  propLogic66 _ _ _ Shared03.fact129 fact623 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact625 : FirstCountableTopology (sp17) :=
  propLogic37 _ _ _ Shared03.fact762 Shared03.fact1479 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : FirstCountableTopology (sp4) :=
  propLogic66 _ _ _ Shared03.fact117 fact625 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact627 : SecondCountableTopology (sp17) :=
  propLogic37 _ _ _ Shared03.fact761 Shared03.fact1491 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : SecondCountableTopology (sp4) :=
  propLogic66 _ _ _ Shared03.fact130 fact627 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact629 : ¬(BaireSpace (sp4)) :=
  propLogic19 _ _ _ Shared03.fact679 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact630 : T0Space (sp17) :=
  propLogic37 _ _ _ Shared03.fact784 Shared03.fact1494 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact631 : T0Space (sp4) :=
  propLogic66 _ _ _ Shared03.fact133 fact630 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp17)))
private theorem fact632 : TopologyByExample.TDSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact744 Shared03.fact1821 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact633 : T1Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact217 Shared03.fact1817 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact941 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact635 : ¬(T2Space (sp70)) :=
  propLogic35 _ _ _ Shared03.fact952 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact636 : TopologyByExample.DSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact218 Shared03.fact1833 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact242 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact243 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic35 _ _ _ Shared03.fact716 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact740 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact719 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact718 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact643 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact206 Shared03.fact1830 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact644 : CompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact931 Shared03.fact1827 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact645 : LocallyCompactSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact205 Shared03.fact1829 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact646 : PrespectralSpace (sp70) :=
  propLogic83 _ _ _ Shared03.fact204 Shared03.fact1828 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic38 _ _ _ Shared03.fact1836 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact649 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact956 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact650 : ¬(Finite (sp70)) :=
  propLogic35 _ _ _ Shared03.fact735 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact651 : Countable (sp70) :=
  propLogic83 _ _ _ Shared03.fact721 Shared03.fact1832 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact652 : FirstCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared03.fact226 Shared03.fact1834 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact653 : SecondCountableTopology (sp70) :=
  propLogic83 _ _ _ Shared03.fact225 Shared03.fact1831 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact654 : ¬(BaireSpace (sp70)) :=
  propLogic35 _ _ _ Shared03.fact724 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact655 : T0Space (sp70) :=
  propLogic83 _ _ _ Shared03.fact253 Shared03.fact1839 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact656 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1547 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact657 : ¬(T1Space (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact658 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic34 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact659 : ¬(T2Space (sp26)) :=
  propLogic34 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact660 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1541 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact661 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1549 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact662 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1546 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact663 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1526 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact664 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic37 _ _ _ Shared03.fact770 Shared02.fact1544 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact665 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1529 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact666 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1531 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact667 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic37 _ _ _ Shared03.fact297 Shared02.fact1540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact668 : CompactSpace (sp26) :=
  propLogic37 _ _ _ Shared03.fact284 Shared02.fact1535 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact669 : LocallyCompactSpace (sp26) :=
  propLogic37 _ _ _ Shared03.fact296 Shared02.fact1543 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact670 : PrespectralSpace (sp26) :=
  propLogic37 _ _ _ Shared02.fact1111 Shared02.fact1537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact671 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact672 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic34 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact673 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic34 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact674 : ¬(Finite (sp26)) :=
  propLogic34 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact675 : Countable (sp56) :=
  propLogic83 _ _ _ Shared03.fact129 fact622 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact676 : Countable (sp26) :=
  propLogic37 _ _ _ Shared03.fact305 fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact677 : FirstCountableTopology (sp26) :=
  propLogic37 _ _ _ Shared03.fact760 Shared02.fact1542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact678 : SecondCountableTopology (sp26) :=
  propLogic37 _ _ _ Shared03.fact775 Shared02.fact1545 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact679 : ¬(BaireSpace (sp26)) :=
  propLogic36 _ _ _ Shared02.fact1530 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact680 : T0Space (sp26) :=
  propLogic37 _ _ _ Shared03.fact349 Shared02.fact1548 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp56)))
private theorem fact681 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1547 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact682 : ¬(T1Space (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1383 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact684 : ¬(T2Space (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1388 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact685 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1541 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact686 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1549 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact687 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1546 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact688 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1526 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact689 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1374 Shared02.fact1544 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact690 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1529 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact691 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1531 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact692 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1325 Shared02.fact1540 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact693 : ¬(CompactSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1321 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact694 : LocallyCompactSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1324 Shared02.fact1543 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact695 : PrespectralSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1353 Shared02.fact1537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic66 _ _ _ Shared03.fact1315 Shared02.fact1533 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1332 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact698 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact699 : ¬(Finite (sp25)) :=
  propLogic19 _ _ _ Shared03.fact1360 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact700 : Countable (sp25) :=
  propLogic66 _ _ _ Shared03.fact1327 fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact701 : FirstCountableTopology (sp25) :=
  propLogic66 _ _ _ Shared03.fact1362 Shared02.fact1542 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact702 : SecondCountableTopology (sp25) :=
  propLogic66 _ _ _ Shared03.fact1376 Shared02.fact1545 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact703 : ¬(BaireSpace (sp25)) :=
  propLogic12 _ _ _ Shared02.fact1530 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact704 : T0Space (sp25) :=
  propLogic66 _ _ _ Shared03.fact1338 Shared02.fact1548 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp56)))
private theorem fact705 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic14 _ _ fact681 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition706 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1472 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition707 : Nonempty (sp25) := by
  have h1473 : Nonempty TopologyByExample.KhalimskyLine := condition706
  let : Nonempty TopologyByExample.KhalimskyLine := h1473
  have h1471 : Nonempty (sp25) := inferInstance
  exact h1471
private theorem fact708 : ¬(T1Space (sp10)) :=
  have _h1474 : Nonempty (sp25) := condition707
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1477 : Nonempty (sp25) := condition707
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact710 : ¬(T2Space (sp10)) :=
  have _h1480 : Nonempty (sp25) := condition707
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact711 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic14 _ _ fact685 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact712 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic14 _ _ fact686 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact713 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic14 _ _ fact687 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact714 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic14 _ _ fact688 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact715 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic18 _ _ fact689 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact716 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic14 _ _ fact690 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact717 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic14 _ _ fact691 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact718 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic18 _ _ fact692 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact719 : CompactSpace (sp10) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact720 : LocallyCompactSpace (sp10) :=
  propLogic18 _ _ fact694 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact721 : PrespectralSpace (sp10) :=
  propLogic18 _ _ fact695 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact722 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic18 _ _ fact696 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic14 _ _ fact697 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact724 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1509 : Nonempty (sp25) := condition707
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact725 : ¬(Finite (sp10)) :=
  propLogic14 _ _ fact699 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact726 : Countable (sp10) :=
  propLogic18 _ _ fact700 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact727 : FirstCountableTopology (sp10) :=
  propLogic18 _ _ fact701 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact728 : SecondCountableTopology (sp10) :=
  propLogic18 _ _ fact702 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact729 : ¬(BaireSpace (sp10)) :=
  propLogic14 _ _ fact703 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact730 : T0Space (sp10) :=
  propLogic18 _ _ fact704 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact731 : TopologicalSpace.NoetherianSpace (sp56) :=
  propLogic83 _ _ _ Shared03.fact290 Shared03.fact1354 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact732 : ¬(Finite (sp56)) :=
  propLogic35 _ _ _ Shared03.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact733 : TopologyByExample.TDSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1805 Shared02.fact418 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact734 : T1Space (sp47) :=
  propLogic66 _ _ _ Shared02.fact1735 Shared00.fact1049 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1040 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact736 : ¬(T2Space (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1050 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact737 : TopologyByExample.DSpace (sp47) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared02.fact384 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact430 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact412 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact740 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1027 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1043 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1028 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1030 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact744 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared02.fact370 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact745 : CompactSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared00.fact1033 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact746 : LocallyCompactSpace (sp47) :=
  propLogic66 _ _ _ fact55 Shared00.fact1041 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact747 : ¬(PrespectralSpace (sp47)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact748 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic12 _ _ _ Shared02.fact350 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1042 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1052 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact751 : ¬(Finite (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1038 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact752 : ¬(Countable (sp47)) :=
  propLogic12 _ _ _ Shared00.fact1036 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact753 : ¬(FirstCountableTopology (sp47)) :=
  propLogic12 _ _ _ Shared02.fact392 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact754 : ¬(SecondCountableTopology (sp47)) :=
  propLogic12 _ _ _ Shared02.fact407 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact755 : BaireSpace (sp47) :=
  propLogic66 _ _ _ Shared03.fact1782 Shared00.fact1029 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact756 : T0Space (sp47) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared02.fact425 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact757 : TopologyByExample.TDSpace (sp16) :=
  propLogic37 _ _ _ fact3 Shared03.fact1807 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact758 : ¬(T1Space (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1815 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact760 : ¬(T2Space (sp16)) :=
  propLogic36 _ _ _ Shared00.fact981 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact761 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1794 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact764 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic36 _ _ _ Shared00.fact942 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact967 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact943 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact946 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact768 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic37 _ _ _ fact18 Shared03.fact1790 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact769 : ¬(CompactSpace (sp16)) :=
  propLogic34 _ _ _ fact22 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact770 : LocallyCompactSpace (sp16) :=
  propLogic37 _ _ _ fact17 Shared00.fact965 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact771 : PrespectralSpace (sp16) :=
  propLogic37 _ _ _ fact27 Shared00.fact952 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact772 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact966 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic36 _ _ _ Shared00.fact983 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact775 : ¬(Finite (sp16)) :=
  propLogic36 _ _ _ Shared00.fact960 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact776 : ¬(Countable (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1792 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact777 : ¬(FirstCountableTopology (sp16)) :=
  propLogic34 _ _ _ fact34 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact778 : ¬(SecondCountableTopology (sp16)) :=
  propLogic36 _ _ _ Shared03.fact1801 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact779 : BaireSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact780 : BaireSpace (sp16) :=
  propLogic37 _ _ _ fact779 Shared03.fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact781 : T0Space (sp16) :=
  propLogic37 _ _ _ fact40 Shared03.fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact782 : TopologyByExample.TDSpace (sp50) :=
  propLogic17 _ _ _ fact3 Shared03.fact992 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition783 : Nonempty TopologyByExample.ThomasPlank := by
  have h1628 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h1628
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition784 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1630 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1630
private theorem fact785 : ¬(T1Space (sp50)) :=
  have _h1629 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1631 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic12 _ _ _ Shared02.fact656 («conditional_rule.product-t1» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1634 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1635 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic76 _ _ _ Shared02.fact650 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact787 : ¬(T2Space (sp50)) :=
  have _h1638 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1639 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic12 _ _ _ Shared02.fact657 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact788 : TopologyByExample.DSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact789 : TopologyByExample.DSpace (sp50) :=
  propLogic17 _ _ _ fact788 Shared03.fact964 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact790 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact791 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic0 _ _ fact790 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact792 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic17 _ _ _ fact791 Shared03.fact966 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact793 : TopologyByExample.SoberSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact794 : TopologyByExample.SoberSpace (sp50) :=
  propLogic17 _ _ _ fact793 Shared03.fact965 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact795 : ¬(AlexandrovDiscrete TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact796 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1658 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1659 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic19 _ _ _ fact795 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact797 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact3 fact795 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact798 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1664 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1665 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic77 _ _ _ _ _ fact797 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact799 : ¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank) :=
  propLogic7 _ _ _ fact3 fact795 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact800 : ¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact799 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact801 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1672 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1673 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic19 _ _ _ fact800 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact802 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1676 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1677 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic19 _ _ _ fact799 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic17 _ _ _ fact18 Shared03.fact978 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : ¬(CompactSpace (sp50)) :=
  have _h1682 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic19 _ _ _ fact22 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : LocallyCompactSpace (sp50) :=
  propLogic17 _ _ _ fact17 Shared03.fact962 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : PrespectralSpace (sp50) :=
  propLogic17 _ _ _ fact27 Shared03.fact976 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact807 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1690 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1691 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic72 _ _ _ _ _ Shared03.fact972 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1694 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1695 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic12 _ _ _ Shared02.fact651 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1698 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1699 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic12 _ _ _ Shared02.fact660 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : ¬(Finite (sp50)) :=
  have _h1702 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1703 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic12 _ _ _ Shared02.fact648 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact811 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.ThomasPlank.not_countableChainCondition
private theorem fact812 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ThomasPlank) :=
  propLogic23 _ _ fact811 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ThomasPlank)))
private theorem fact813 : ¬(Countable TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact812 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact814 : ¬(Countable (sp50)) :=
  have _h1710 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic19 _ _ _ fact813 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact815 : ¬(FirstCountableTopology (sp50)) :=
  have _h1714 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic21 _ _ fact34 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : ¬(SecondCountableTopology (sp50)) :=
  have _h1717 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic21 _ _ fact36 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact817 : BaireSpace (sp50) :=
  have _h1720 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1721 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition784
  propLogic71 _ _ _ _ _ _ _ fact779 Shared03.fact962 Shared03.fact966 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact818 : T0Space (sp50) :=
  propLogic17 _ _ _ fact40 Shared03.fact991 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : TopologyByExample.TDSpace (sp60) :=
  propLogic17 _ _ _ fact3 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact820 : T1Space (sp60) :=
  propLogic17 _ _ _ fact2 Shared03.fact0 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition821 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1731
private theorem fact822 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1730 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1732 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic76 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact823 : ¬(T2Space (sp60)) :=
  have _h1735 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1736 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact824 : TopologyByExample.DSpace (sp60) :=
  propLogic17 _ _ _ fact788 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact825 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic17 _ _ _ fact791 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact826 : TopologyByExample.SoberSpace (sp60) :=
  propLogic17 _ _ _ fact793 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact827 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1745 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1746 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact828 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1749 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1750 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic24 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact829 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1753 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1754 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact830 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1757 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1758 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact831 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic17 _ _ _ fact18 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact832 : ¬(CompactSpace (sp60)) :=
  have _h1763 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1764 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic19 _ _ _ fact22 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact833 : LocallyCompactSpace (sp60) :=
  propLogic17 _ _ _ fact17 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact834 : PrespectralSpace (sp60) :=
  propLogic17 _ _ _ fact27 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact835 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1771 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1772 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic72 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact836 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1775 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1776 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact837 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1779 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1780 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact838 : ¬(Finite (sp60)) :=
  have _h1783 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1784 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact839 : ¬(Countable (sp60)) :=
  have _h1787 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic12 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact840 : ¬(FirstCountableTopology (sp60)) :=
  have _h1791 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic21 _ _ fact34 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact841 : ¬(SecondCountableTopology (sp60)) :=
  have _h1794 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic21 _ _ fact36 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact842 : BaireSpace (sp60) :=
  have _h1797 : Nonempty TopologyByExample.ThomasPlank := condition783
  have _h1798 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition821
  propLogic71 _ _ _ _ _ _ _ fact779 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact843 : T0Space (sp60) :=
  propLogic17 _ _ _ fact40 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact844 : TopologyByExample.TDSpace (sp71) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact1587 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact845 : T1Space (sp71) :=
  propLogic83 _ _ _ Shared02.fact1735 Shared03.fact1561 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp71)) :=
  propLogic38 _ _ _ Shared03.fact1576 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact847 : ¬(T2Space (sp71)) :=
  propLogic38 _ _ _ Shared01.fact686 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact848 : TopologyByExample.DSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact1562 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact849 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact1736 Shared03.fact1597 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact850 : TopologyByExample.SoberSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact1729 Shared01.fact683 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic38 _ _ _ Shared01.fact647 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact657 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact854 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact656 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact855 : ¬(TopologyByExample.CoreCompactSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact667 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact856 : CompactSpace (sp71) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact1548 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact857 : ¬(LocallyCompactSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact655 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact858 : ¬(PrespectralSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact663 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact859 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared03.fact1543 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact678 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic38 _ _ _ Shared01.fact688 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact862 : ¬(Finite (sp71)) :=
  propLogic38 _ _ _ Shared01.fact674 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact863 : ¬(Countable (sp71)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact864 : ¬(FirstCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared01.fact646 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact865 : ¬(SecondCountableTopology (sp71)) :=
  propLogic38 _ _ _ Shared01.fact682 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact866 : BaireSpace (sp71) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared01.fact660 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact867 : T0Space (sp71) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact1591 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
private theorem fact868 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact913 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact869 : ¬(T1Space (sp39)) :=
  propLogic12 _ _ _ Shared03.fact917 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact905 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact871 : ¬(T2Space (sp39)) :=
  propLogic12 _ _ _ Shared03.fact919 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact872 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact897 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact873 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact920 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact874 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact911 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact875 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic12 _ _ _ Shared03.fact868 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact876 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact907 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact877 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact871 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact878 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact879 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared03.fact892 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact880 : CompactSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared03.fact885 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact881 : LocallyCompactSpace (sp39) :=
  propLogic66 _ _ _ fact55 Shared03.fact906 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact882 : ¬(PrespectralSpace (sp39)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact883 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared03.fact882 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact884 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact885 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic12 _ _ _ Shared03.fact924 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact886 : ¬(Finite (sp39)) :=
  propLogic12 _ _ _ Shared03.fact900 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact887 : ¬(Countable (sp39)) :=
  propLogic12 _ _ _ Shared03.fact895 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact888 : ¬(FirstCountableTopology (sp39)) :=
  propLogic12 _ _ _ Shared03.fact901 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact889 : ¬(SecondCountableTopology (sp39)) :=
  propLogic12 _ _ _ Shared03.fact909 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact890 : BaireSpace (sp39) :=
  propLogic66 _ _ _ Shared03.fact1782 Shared03.fact878 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact891 : T0Space (sp39) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared03.fact915 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact892 : TopologyByExample.TDSpace (sp28) :=
  propLogic18 _ _ fact70 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition893 : Nonempty (Circle × Circle) := by
  have h1903 : Nonempty Circle := condition57
  let : Nonempty Circle := h1903
  have h1904 : Nonempty Circle := condition57
  let : Nonempty Circle := h1904
  have h1902 : Nonempty (Circle × Circle) := inferInstance
  exact h1902
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition894 : Nonempty (sp53) := by
  have h1905 : Nonempty (Circle × Circle) := condition893
  let : Nonempty (Circle × Circle) := h1905
  have h1901 : Nonempty (sp53) := inferInstance
  exact h1901
private theorem fact895 : ¬(T1Space (sp28)) :=
  have _h1906 : Nonempty (sp53) := condition894
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h1909 : Nonempty (sp53) := condition894
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact897 : ¬(T2Space (sp28)) :=
  have _h1912 : Nonempty (sp53) := condition894
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact898 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic14 _ _ fact74 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact899 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ fact75 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact900 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ fact76 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact901 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic13 _ _ fact77 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact902 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic25 _ _ _ fact78 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact903 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic14 _ _ fact79 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact904 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic14 _ _ fact80 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact905 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic18 _ _ fact81 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact906 : CompactSpace (sp28) :=
  propLogic18 _ _ fact82 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact907 : LocallyCompactSpace (sp28) :=
  propLogic18 _ _ fact83 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact908 : ¬(PrespectralSpace (sp28)) :=
  propLogic14 _ _ fact84 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact909 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ fact85 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact910 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ fact86 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact911 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h1941 : Nonempty (sp53) := condition894
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact912 : ¬(Finite (sp28)) :=
  propLogic14 _ _ fact88 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact913 : ¬(Countable (sp28)) :=
  propLogic14 _ _ fact89 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact914 : ¬(FirstCountableTopology (sp28)) :=
  propLogic14 _ _ fact90 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact915 : ¬(SecondCountableTopology (sp28)) :=
  propLogic14 _ _ fact91 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact916 : BaireSpace (sp28) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact917 : T0Space (sp28) :=
  propLogic18 _ _ fact93 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact918 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1043 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact919 : ¬(T1Space (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1046 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact920 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1036 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact921 : ¬(T2Space (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1048 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact922 : TopologyByExample.DSpace (sp54) :=
  propLogic66 _ _ _ Shared02.fact1725 Shared02.fact1031 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact923 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1049 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact924 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact925 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1005 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1039 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact927 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1008 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact928 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1016 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact929 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared02.fact1024 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact930 : CompactSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared02.fact1021 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact931 : LocallyCompactSpace (sp54) :=
  propLogic66 _ _ _ fact55 Shared02.fact1037 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact932 : ¬(PrespectralSpace (sp54)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact933 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared02.fact1018 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact934 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact935 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1052 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact936 : ¬(Finite (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1033 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact937 : ¬(Countable (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1028 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact938 : ¬(FirstCountableTopology (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1034 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact939 : ¬(SecondCountableTopology (sp54)) :=
  propLogic12 _ _ _ Shared02.fact1040 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact940 : BaireSpace (sp54) :=
  propLogic66 _ _ _ Shared03.fact1782 Shared02.fact1015 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact941 : T0Space (sp54) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared02.fact1044 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
private theorem fact942 : TopologyByExample.TDSpace (sp76) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact436 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact943 : T1Space (sp76) :=
  propLogic83 _ _ _ Shared02.fact1735 Shared03.fact417 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact944 : ¬(TopologyByExample.KCSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact435 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact945 : ¬(T2Space (sp76)) :=
  propLogic38 _ _ _ Shared03.fact439 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact946 : TopologyByExample.DSpace (sp76) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact418 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact947 : ¬(TopologyByExample.WellFilteredSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact419 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact948 : ¬(TopologyByExample.SoberSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact420 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp76)) :=
  propLogic38 _ _ _ Shared03.fact416 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact950 : ¬(TopologyByExample.ScottTopologySpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact437 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact951 : ¬(TopologyByExample.BSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact422 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact952 : ¬(TopologyByExample.CSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact421 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact953 : TopologyByExample.CoreCompactSpace (sp76) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact429 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact954 : CompactSpace (sp76) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact426 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact955 : LocallyCompactSpace (sp76) :=
  propLogic83 _ _ _ fact55 Shared03.fact428 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact956 : ¬(PrespectralSpace (sp76)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact957 : TopologyByExample.CoherentSpace (sp76) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared03.fact425 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact958 : ¬(TopologicalSpace.NoetherianSpace (sp76)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact959 : ¬(ZeroDimensionalSpace (sp76)) :=
  propLogic38 _ _ _ Shared03.fact441 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact960 : ¬(Finite (sp76)) :=
  propLogic38 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact961 : ¬(Countable (sp76)) :=
  propLogic38 _ _ _ Shared03.fact432 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact962 : ¬(FirstCountableTopology (sp76)) :=
  propLogic38 _ _ _ Shared03.fact415 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact963 : ¬(SecondCountableTopology (sp76)) :=
  propLogic38 _ _ _ Shared03.fact433 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact964 : BaireSpace (sp76) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared03.fact423 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact965 : T0Space (sp76) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact438 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (CofiniteTopology ℝ)))
private theorem fact966 : ¬(TopologyByExample.TDSpace (sp74)) :=
  propLogic38 _ _ _ Shared03.fact912 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact967 : ¬(T1Space (sp74)) :=
  propLogic38 _ _ _ Shared03.fact950 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact968 : ¬(TopologyByExample.KCSpace (sp74)) :=
  propLogic38 _ _ _ Shared02.fact1249 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact969 : ¬(T2Space (sp74)) :=
  propLogic38 _ _ _ Shared02.fact1256 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact970 : TopologyByExample.DSpace (sp74) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact937 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact971 : TopologyByExample.WellFilteredSpace (sp74) :=
  propLogic83 _ _ _ Shared02.fact1736 Shared03.fact877 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact972 : TopologyByExample.SoberSpace (sp74) :=
  propLogic83 _ _ _ Shared02.fact1729 Shared03.fact876 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact973 : ¬(AlexandrovDiscrete (sp74)) :=
  propLogic38 _ _ _ Shared03.fact865 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact974 : ¬(TopologyByExample.ScottTopologySpace (sp74)) :=
  propLogic38 _ _ _ Shared02.fact1344 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact975 : ¬(TopologyByExample.BSpace (sp74)) :=
  propLogic38 _ _ _ Shared03.fact870 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact976 : ¬(TopologyByExample.CSpace (sp74)) :=
  propLogic38 _ _ _ Shared03.fact869 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact977 : TopologyByExample.CoreCompactSpace (sp74) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact891 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact978 : CompactSpace (sp74) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact884 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact979 : LocallyCompactSpace (sp74) :=
  propLogic83 _ _ _ fact55 Shared03.fact875 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact980 : ¬(PrespectralSpace (sp74)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact981 : TopologyByExample.CoherentSpace (sp74) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared02.fact1342 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace (sp74)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp74)) :=
  propLogic38 _ _ _ Shared02.fact1346 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact984 : ¬(Finite (sp74)) :=
  propLogic38 _ _ _ Shared02.fact1248 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact985 : ¬(Countable (sp74)) :=
  propLogic38 _ _ _ Shared03.fact935 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact986 : ¬(FirstCountableTopology (sp74)) :=
  propLogic38 _ _ _ Shared03.fact864 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact987 : ¬(SecondCountableTopology (sp74)) :=
  propLogic38 _ _ _ Shared03.fact945 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact988 : BaireSpace (sp74) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared02.fact1341 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact989 : T0Space (sp74) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact914 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact990 : TopologyByExample.TDSpace (sp67) :=
  propLogic29 _ _ fact3 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact991 : ¬(T1Space (sp67)) :=
  have _h2102 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2105 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact993 : ¬(T2Space (sp67)) :=
  have _h2108 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact994 : TopologyByExample.DSpace (sp67) :=
  propLogic29 _ _ fact788 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact995 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic29 _ _ fact791 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact996 : TopologyByExample.SoberSpace (sp67) :=
  propLogic29 _ _ fact793 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact997 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic21 _ _ fact795 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact998 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic122 _ _ _ fact797 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact999 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic27 _ _ fact800 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1000 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic27 _ _ fact799 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1001 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic29 _ _ fact18 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1002 : ¬(CompactSpace (sp67)) :=
  propLogic27 _ _ fact22 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1003 : LocallyCompactSpace (sp67) :=
  propLogic29 _ _ fact17 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1004 : PrespectralSpace (sp67) :=
  propLogic29 _ _ fact27 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1005 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact790 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1006 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic29 _ _ fact1005 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic23 _ _ fact22 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1008 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic27 _ _ fact1007 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1009 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2141 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1010 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1011 : ¬(Finite (sp67)) :=
  propLogic27 _ _ fact1010 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1012 : ¬(Countable (sp67)) :=
  propLogic27 _ _ fact813 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1013 : ¬(FirstCountableTopology (sp67)) :=
  propLogic27 _ _ fact34 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1014 : ¬(SecondCountableTopology (sp67)) :=
  propLogic27 _ _ fact36 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1015 : BaireSpace (sp67) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1016 : T0Space (sp67) :=
  propLogic29 _ _ fact40 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1017 : TopologyByExample.TDSpace (sp68) :=
  propLogic29 _ _ fact3 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1018 : ¬(T1Space (sp68)) :=
  have _h2160 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1019 : ¬(TopologyByExample.KCSpace (sp68)) :=
  have _h2163 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1020 : ¬(T2Space (sp68)) :=
  have _h2166 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1021 : TopologyByExample.DSpace (sp68) :=
  propLogic29 _ _ fact788 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1022 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic29 _ _ fact791 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1023 : TopologyByExample.SoberSpace (sp68) :=
  propLogic29 _ _ fact793 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1024 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic27 _ _ fact795 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1025 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic27 _ _ fact797 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1026 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic27 _ _ fact800 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1027 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic27 _ _ fact799 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1028 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic29 _ _ fact18 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1029 : CompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1030 : LocallyCompactSpace (sp68) :=
  propLogic29 _ _ fact17 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1031 : PrespectralSpace (sp68) :=
  propLogic29 _ _ fact27 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1032 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic29 _ _ fact1005 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic27 _ _ fact1007 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1034 : ¬(ZeroDimensionalSpace (sp68)) :=
  have _h2195 : Nonempty TopologyByExample.ThomasPlank := condition783
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1035 : ¬(Finite (sp68)) :=
  propLogic27 _ _ fact1010 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1036 : ¬(Countable (sp68)) :=
  propLogic27 _ _ fact813 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1037 : ¬(FirstCountableTopology (sp68)) :=
  propLogic27 _ _ fact34 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1038 : ¬(SecondCountableTopology (sp68)) :=
  propLogic27 _ _ fact36 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1039 : BaireSpace (sp68) :=
  propLogic29 _ _ fact779 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1040 : T0Space (sp68) :=
  propLogic29 _ _ fact40 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1041 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic14 _ _ fact142 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1042 : ¬(T1Space (sp8)) :=
  have _h2212 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1043 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2215 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1044 : ¬(T2Space (sp8)) :=
  have _h2218 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1045 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic14 _ _ fact146 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic14 _ _ fact147 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1047 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic14 _ _ fact148 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1048 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ fact149 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic25 _ _ _ fact150 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1050 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic14 _ _ fact151 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1051 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic14 _ _ fact152 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1052 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic14 _ _ fact153 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1053 : ¬(CompactSpace (sp8)) :=
  propLogic14 _ _ fact154 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1054 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic14 _ _ fact155 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1055 : ¬(PrespectralSpace (sp8)) :=
  propLogic14 _ _ fact156 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1056 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic14 _ _ fact157 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic14 _ _ fact158 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2247 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1059 : ¬(Finite (sp8)) :=
  propLogic14 _ _ fact160 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1060 : Countable (sp8) :=
  propLogic18 _ _ fact161 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1061 : ¬(FirstCountableTopology (sp8)) :=
  propLogic14 _ _ fact162 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1062 : ¬(SecondCountableTopology (sp8)) :=
  propLogic14 _ _ fact163 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1063 : BaireSpace (sp8) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1064 : T0Space (sp8) :=
  propLogic18 _ _ fact165 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1065 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic14 _ _ fact168 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1066 : ¬(T1Space (sp32)) :=
  have _h2264 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1067 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h2267 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1068 : ¬(T2Space (sp32)) :=
  have _h2270 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1069 : TopologyByExample.DSpace (sp32) :=
  propLogic18 _ _ fact172 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1070 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic14 _ _ fact173 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1071 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic14 _ _ fact174 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1072 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic13 _ _ fact175 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1073 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic25 _ _ _ fact176 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1074 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic14 _ _ fact177 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1075 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic14 _ _ fact178 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1076 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic14 _ _ fact179 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1077 : ¬(CompactSpace (sp32)) :=
  propLogic14 _ _ fact180 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1078 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic14 _ _ fact181 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1079 : ¬(PrespectralSpace (sp32)) :=
  propLogic14 _ _ fact182 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1080 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic14 _ _ fact183 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1081 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic14 _ _ fact184 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1082 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h2299 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1083 : ¬(Finite (sp32)) :=
  propLogic14 _ _ fact186 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1084 : Countable (sp32) :=
  propLogic18 _ _ fact187 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1085 : ¬(FirstCountableTopology (sp32)) :=
  propLogic14 _ _ fact188 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1086 : ¬(SecondCountableTopology (sp32)) :=
  propLogic14 _ _ fact189 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1087 : BaireSpace (sp32) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1088 : T0Space (sp32) :=
  propLogic18 _ _ fact191 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1089 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic27 _ _ fact192 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact1090 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic27 _ _ fact197 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1091 : ¬(T1Space (sp1)) :=
  propLogic23 _ _ fact1090 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1092 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic27 _ _ fact208 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic23 _ _ fact1092 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1094 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact1095 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h2328 : Nonempty (sp27) := condition193
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1096 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic21 _ _ fact1095 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact1097 : ¬(T2Space (sp1)) :=
  propLogic31 _ _ _ fact1094 fact1096 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1098 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic27 _ _ fact198 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1099 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic27 _ _ fact199 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1100 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic21 _ _ fact200 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1101 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic122 _ _ _ fact201 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1102 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic27 _ _ fact202 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1103 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic27 _ _ fact203 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1104 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic27 _ _ fact204 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1105 : CompactSpace (sp1) :=
  propLogic29 _ _ fact205 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1106 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic27 _ _ fact206 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1107 : ¬(PrespectralSpace (sp1)) :=
  propLogic27 _ _ fact207 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1108 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic27 _ _ fact209 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1109 : LocallyPathConnectedSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp11)))
private theorem fact1110 : LocallyConnectedSpace (sp1) :=
  propLogic1 _ _ fact1109 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp1)))
private theorem fact1111 : CountablyCompactSpace (sp11) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp27)))
private theorem fact1112 : CountablyCompactSpace (sp1) :=
  propLogic29 _ _ fact1111 («conditional_rule.closed-extension-countably-compact» (X := (sp11)))
private theorem fact1113 : ¬(FirstCountableTopology (sp1)) :=
  propLogic27 _ _ fact213 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1114 : ¬(PerfectlyNormalSpace (sp1)) :=
  propLogic43 _ _ _ fact1112 fact1113 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp1)))
private theorem fact1115 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic43 _ _ _ fact1110 fact1114 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp1)))
private theorem fact1116 : ¬(Finite (sp1)) :=
  propLogic27 _ _ fact211 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1117 : Countable (sp1) :=
  propLogic29 _ _ fact212 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1118 : ¬(SecondCountableTopology (sp1)) :=
  propLogic27 _ _ fact214 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1119 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1120 : T0Space (sp1) :=
  propLogic29 _ _ fact216 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic27 _ _ fact217 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1122 : ¬(T1Space (sp12)) :=
  propLogic23 _ _ fact1121 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp12)))
private theorem fact1123 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic27 _ _ fact233 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic23 _ _ fact1123 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp12)))
private theorem fact1125 : TopologyByExample.PathPreconnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp36)))
private theorem fact1126 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp36)) :=
  have _h2391 : Nonempty (sp58) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1127 : ¬(TopologyByExample.ArcConnectedSpace (sp12)) :=
  propLogic21 _ _ fact1126 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp36)))
private theorem fact1128 : ¬(T2Space (sp12)) :=
  propLogic31 _ _ _ fact1125 fact1127 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp12)))
private theorem fact1129 : TopologyByExample.DSpace (sp12) :=
  propLogic29 _ _ fact222 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1130 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic27 _ _ fact223 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1131 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic27 _ _ fact224 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1132 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic21 _ _ fact225 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1133 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic122 _ _ _ fact226 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1134 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic27 _ _ fact227 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1135 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic27 _ _ fact228 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1136 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic27 _ _ fact229 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1137 : CompactSpace (sp12) :=
  propLogic29 _ _ fact230 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1138 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic27 _ _ fact231 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1139 : ¬(PrespectralSpace (sp12)) :=
  propLogic27 _ _ fact232 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic27 _ _ fact234 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1141 : LocallyPathConnectedSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp36)))
private theorem fact1142 : LocallyConnectedSpace (sp12) :=
  propLogic1 _ _ fact1141 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp12)))
private theorem fact1143 : CountablyCompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-countably-compact» (X := (sp58)))
private theorem fact1144 : CountablyCompactSpace (sp12) :=
  propLogic29 _ _ fact1143 («conditional_rule.closed-extension-countably-compact» (X := (sp36)))
private theorem fact1145 : ¬(FirstCountableTopology (sp12)) :=
  propLogic27 _ _ fact238 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1146 : ¬(PerfectlyNormalSpace (sp12)) :=
  propLogic43 _ _ _ fact1144 fact1145 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp12)))
private theorem fact1147 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic43 _ _ _ fact1142 fact1146 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp12)))
private theorem fact1148 : ¬(Finite (sp12)) :=
  propLogic27 _ _ fact236 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1149 : Countable (sp12) :=
  propLogic29 _ _ fact237 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1150 : ¬(SecondCountableTopology (sp12)) :=
  propLogic27 _ _ fact239 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1151 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1152 : T0Space (sp12) :=
  propLogic29 _ _ fact241 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1153 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact964 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1154 : ¬(T2Space (sp24)) :=
  propLogic12 _ _ _ Shared00.fact981 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1155 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact982 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1156 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact974 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1157 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic12 _ _ _ Shared00.fact942 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1158 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact967 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1159 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact943 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1160 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact946 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1161 : LocallyCompactSpace (sp24) :=
  propLogic66 _ _ _ fact55 Shared00.fact965 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1162 : ¬(PrespectralSpace (sp24)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact947 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact966 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic12 _ _ _ Shared00.fact983 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1166 : ¬(Finite (sp24)) :=
  propLogic12 _ _ _ Shared00.fact960 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1167 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1168 : ¬(T1Space (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1535 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1523 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1170 : ¬(T2Space (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1537 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1171 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1517 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1538 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1532 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1175 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact771 Shared00.fact1528 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact1358 Shared00.fact1514 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1179 : ¬(CompactSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1501 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1180 : LocallyCompactSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact1357 Shared00.fact1525 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1181 : PrespectralSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact1355 Shared00.fact1507 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1499 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1527 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1541 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1185 : ¬(Finite (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1519 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1186 : ¬(Countable (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1516 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1187 : FirstCountableTopology (sp7) :=
  propLogic37 _ _ _ Shared03.fact762 Shared00.fact1521 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1188 : ¬(SecondCountableTopology (sp7)) :=
  propLogic36 _ _ _ Shared00.fact1529 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1189 : BaireSpace (sp7) :=
  propLogic37 _ _ _ Shared03.fact1348 Shared00.fact1498 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1190 : T0Space (sp7) :=
  propLogic37 _ _ _ Shared03.fact784 Shared00.fact1533 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
private theorem fact1191 : ¬(T1Space (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1231 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1192 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1217 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1193 : ¬(T2Space (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1232 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1194 : TopologyByExample.DSpace (sp40) :=
  propLogic37 _ _ _ Shared00.fact1784 Shared03.fact1695 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1195 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic37 _ _ _ Shared00.fact995 Shared01.fact1233 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1196 : TopologyByExample.SoberSpace (sp40) :=
  propLogic37 _ _ _ Shared00.fact994 Shared01.fact1226 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1197 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1234 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1198 : ¬(Finite (sp40)) :=
  propLogic36 _ _ _ Shared01.fact1214 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1199 : BaireSpace (sp40) :=
  propLogic37 _ _ _ Shared03.fact1348 Shared01.fact1198 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
private theorem fact1200 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact892 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1201 : ¬(T1Space (sp35)) :=
  propLogic12 _ _ _ Shared01.fact895 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1202 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact885 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1203 : ¬(T2Space (sp35)) :=
  propLogic12 _ _ _ Shared01.fact897 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1204 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact876 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1205 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact898 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1206 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact891 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1207 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic12 _ _ _ Shared01.fact854 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1208 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact887 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1209 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic19 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1210 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic19 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1211 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact1789 Shared01.fact871 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1212 : CompactSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact1785 Shared01.fact866 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1213 : LocallyCompactSpace (sp35) :=
  propLogic66 _ _ _ fact55 Shared01.fact886 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1214 : ¬(PrespectralSpace (sp35)) :=
  propLogic19 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1215 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic66 _ _ _ Shared02.fact1714 Shared01.fact864 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1216 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic19 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1217 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic12 _ _ _ Shared01.fact902 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1218 : ¬(Finite (sp35)) :=
  propLogic12 _ _ _ Shared01.fact879 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1219 : ¬(Countable (sp35)) :=
  propLogic12 _ _ _ Shared01.fact874 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1220 : FirstCountableTopology (sp35) :=
  propLogic66 _ _ _ Shared03.fact1797 Shared01.fact881 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1221 : ¬(SecondCountableTopology (sp35)) :=
  propLogic12 _ _ _ Shared01.fact889 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1222 : BaireSpace (sp35) :=
  propLogic66 _ _ _ Shared03.fact1782 Shared01.fact859 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1223 : T0Space (sp35) :=
  propLogic66 _ _ _ Shared03.fact1812 Shared01.fact893 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1224 : TopologyByExample.TDSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact1806 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1225 : ¬(T1Space (sp63)) :=
  propLogic38 _ _ _ Shared03.fact916 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1226 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1227 : ¬(T2Space (sp63)) :=
  propLogic38 _ _ _ Shared03.fact918 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1228 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact896 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1229 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact903 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1230 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact910 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1231 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic35 _ _ _ fact316 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1232 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact898 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1233 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic35 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1234 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic35 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1235 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact890 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1236 : CompactSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact883 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1237 : LocallyCompactSpace (sp63) :=
  propLogic83 _ _ _ fact55 Shared03.fact889 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1238 : ¬(PrespectralSpace (sp63)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1239 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared02.fact439 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1241 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic38 _ _ _ Shared03.fact923 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1242 : ¬(Finite (sp63)) :=
  propLogic38 _ _ _ Shared03.fact899 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1243 : ¬(Countable (sp63)) :=
  propLogic38 _ _ _ Shared03.fact894 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1244 : FirstCountableTopology (sp63) :=
  propLogic83 _ _ _ Shared03.fact1797 Shared03.fact1798 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1245 : ¬(SecondCountableTopology (sp63)) :=
  propLogic38 _ _ _ Shared03.fact908 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1246 : BaireSpace (sp63) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared03.fact872 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1247 : T0Space (sp63) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact902 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1248 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1653 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1249 : ¬(T1Space (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1656 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1250 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1646 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1251 : ¬(T2Space (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1658 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1252 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic36 _ _ _ Shared02.fact1660 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1253 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic36 _ _ _ Shared02.fact1671 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1254 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic36 _ _ _ Shared02.fact1667 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1255 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1619 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1256 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic37 _ _ _ Shared03.fact1284 Shared02.fact1664 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1257 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1622 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1258 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1624 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1259 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic37 _ _ _ Shared03.fact1030 Shared01.fact1640 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1260 : ¬(CompactSpace (sp31)) :=
  propLogic34 _ _ _ Shared03.fact1264 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1261 : LocallyCompactSpace (sp31) :=
  propLogic37 _ _ _ Shared03.fact1029 Shared01.fact1647 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1262 : PrespectralSpace (sp31) :=
  propLogic37 _ _ _ Shared02.fact526 Shared01.fact1635 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1263 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic37 _ _ _ Shared02.fact520 Shared02.fact1658 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1264 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic34 _ _ _ Shared03.fact1277 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1265 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic36 _ _ _ Shared01.fact1662 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1266 : ¬(Finite (sp31)) :=
  propLogic34 _ _ _ Shared03.fact1263 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1267 : ¬(Countable (sp31)) :=
  propLogic34 _ _ _ Shared03.fact1032 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1268 : FirstCountableTopology (sp31) :=
  propLogic37 _ _ _ Shared03.fact1044 Shared02.fact1662 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1269 : ¬(SecondCountableTopology (sp31)) :=
  propLogic34 _ _ _ Shared03.fact1047 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1270 : BaireSpace (sp31) :=
  propLogic37 _ _ _ Shared03.fact1261 Shared02.fact1656 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1271 : T0Space (sp31) :=
  propLogic37 _ _ _ Shared03.fact1050 Shared02.fact1669 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp48)))
private theorem fact1272 : TopologyByExample.DSpace (sp64) :=
  propLogic66 _ _ _ Shared03.fact1040 Shared00.fact1784 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1273 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact539 Shared00.fact995 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1274 : TopologyByExample.SoberSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact536 Shared00.fact994 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1275 : PrespectralSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact526 Shared03.fact1355 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1276 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic66 _ _ _ Shared02.fact520 Shared03.fact1717 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1277 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h2693 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h2694 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2693
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h2694
  have h2692 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h2693
    let h_nonempty := h2694
    exact (inferInstance))
  exact h2692
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1278 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h2696 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h2696
private theorem fact1279 : ¬(T1Space (sp42)) :=
  have _h2695 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2697 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic35 _ _ _ Shared03.fact916 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1280 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h2700 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2701 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic67 _ _ _ Shared03.fact904 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1281 : ¬(T2Space (sp42)) :=
  have _h2704 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2705 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic35 _ _ _ Shared03.fact918 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h2708 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2709 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic35 _ _ _ Shared03.fact923 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1283 : ¬(Finite (sp42)) :=
  have _h2712 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2713 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic35 _ _ _ Shared03.fact899 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1284 : ¬(Countable (sp42)) :=
  have _h2716 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1277
  have _h2717 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic35 _ _ _ Shared03.fact894 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1285 : ¬(SecondCountableTopology (sp42)) :=
  have _h2720 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1278
  propLogic21 _ _ Shared03.fact908 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1286 : TopologyByExample.TDSpace (sp21) :=
  propLogic18 _ _ fact408 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1287 : Nonempty (sp46) := by
  have h2726 : Nonempty (Circle × Circle) := condition893
  let : Nonempty (Circle × Circle) := h2726
  have h2725 : Nonempty (sp46) := inferInstance
  exact h2725
private theorem fact1288 : ¬(T1Space (sp21)) :=
  have _h2727 : Nonempty (sp46) := condition1287
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1289 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2730 : Nonempty (sp46) := condition1287
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1290 : ¬(T2Space (sp21)) :=
  have _h2733 : Nonempty (sp46) := condition1287
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1291 : TopologyByExample.DSpace (sp21) :=
  propLogic18 _ _ fact412 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1292 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic14 _ _ fact413 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1293 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic14 _ _ fact414 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1294 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic13 _ _ fact415 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1295 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic25 _ _ _ fact416 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1296 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic14 _ _ fact417 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1297 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic14 _ _ fact418 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1298 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic18 _ _ fact419 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1299 : CompactSpace (sp21) :=
  propLogic18 _ _ fact420 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1300 : LocallyCompactSpace (sp21) :=
  propLogic18 _ _ fact421 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1301 : ¬(PrespectralSpace (sp21)) :=
  propLogic14 _ _ fact422 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1302 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ fact423 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1303 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic14 _ _ fact424 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1304 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2762 : Nonempty (sp46) := condition1287
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1305 : ¬(Finite (sp21)) :=
  propLogic14 _ _ fact426 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1306 : ¬(Countable (sp21)) :=
  propLogic14 _ _ fact427 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1307 : FirstCountableTopology (sp21) :=
  propLogic18 _ _ fact428 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1308 : SecondCountableTopology (sp21) :=
  propLogic18 _ _ fact429 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1309 : BaireSpace (sp21) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1310 : T0Space (sp21) :=
  propLogic18 _ _ fact431 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1311 : TopologyByExample.TDSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1805 Shared03.fact1016 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1312 : ¬(T1Space (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1019 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1313 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1274 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1314 : ¬(T2Space (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1291 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1315 : ¬(TopologyByExample.DSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1003 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1316 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1013 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1317 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1014 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic35 _ _ _ fact316 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic35 _ _ _ fact463 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1320 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic35 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1321 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic35 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1322 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact1267 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1323 : CompactSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared02.fact619 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1324 : LocallyCompactSpace (sp69) :=
  propLogic83 _ _ _ fact55 Shared03.fact1266 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1325 : ¬(PrespectralSpace (sp69)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1326 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared02.fact618 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1327 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1328 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1329 : ¬(Finite (sp69)) :=
  propLogic38 _ _ _ Shared03.fact1273 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1330 : ¬(Countable (sp69)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1331 : FirstCountableTopology (sp69) :=
  propLogic83 _ _ _ Shared03.fact1797 Shared03.fact1006 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1332 : SecondCountableTopology (sp69) :=
  propLogic83 _ _ _ fact404 Shared03.fact1010 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1333 : BaireSpace (sp69) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared03.fact999 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1334 : T0Space (sp69) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact1012 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1335 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic14 _ _ fact480 («conditional_rule.closed-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1336 : Nonempty (sp49) := by
  have h2828 : Nonempty (Circle × Circle) := condition893
  let : Nonempty (Circle × Circle) := h2828
  have h2827 : Nonempty (sp49) := inferInstance
  exact h2827
private theorem fact1337 : ¬(T1Space (sp23)) :=
  have _h2829 : Nonempty (sp49) := condition1336
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp49)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h2832 : Nonempty (sp49) := condition1336
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp49)))
private theorem fact1339 : ¬(T2Space (sp23)) :=
  have _h2835 : Nonempty (sp49) := condition1336
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp49)))
private theorem fact1340 : TopologyByExample.DSpace (sp23) :=
  propLogic18 _ _ fact484 («conditional_rule.closed-extension-d-space» (X := (sp49)))
private theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ fact485 («conditional_rule.closed-extension-well-filtered» (X := (sp49)))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ fact486 («conditional_rule.closed-extension-sober» (X := (sp49)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic13 _ _ fact487 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp49)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic25 _ _ _ fact488 («conditional_rule.closed-extension-scott» (X := (sp49)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic14 _ _ fact489 («conditional_rule.closed-extension-b-space» (X := (sp49)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic14 _ _ fact490 («conditional_rule.closed-extension-c-space» (X := (sp49)))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic18 _ _ fact491 («conditional_rule.closed-extension-core-compact» (X := (sp49)))
private theorem fact1348 : CompactSpace (sp23) :=
  propLogic18 _ _ fact492 («conditional_rule.closed-extension-compact» (X := (sp49)))
private theorem fact1349 : LocallyCompactSpace (sp23) :=
  propLogic18 _ _ fact493 («conditional_rule.closed-extension-locally-compact» (X := (sp49)))
private theorem fact1350 : ¬(PrespectralSpace (sp23)) :=
  propLogic14 _ _ fact494 («conditional_rule.closed-extension-compact-open-basis» (X := (sp49)))
private theorem fact1351 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic18 _ _ fact495 («conditional_rule.closed-extension-coherent» (X := (sp49)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic14 _ _ fact496 («conditional_rule.closed-extension-noetherian» (X := (sp49)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h2864 : Nonempty (sp49) := condition1336
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact1354 : ¬(Finite (sp23)) :=
  propLogic14 _ _ fact498 («conditional_rule.closed-extension-finite» (X := (sp49)))
private theorem fact1355 : ¬(Countable (sp23)) :=
  propLogic14 _ _ fact499 («conditional_rule.closed-extension-countable» (X := (sp49)))
private theorem fact1356 : FirstCountableTopology (sp23) :=
  propLogic18 _ _ fact500 («conditional_rule.closed-extension-first-countable» (X := (sp49)))
private theorem fact1357 : SecondCountableTopology (sp23) :=
  propLogic18 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp49)))
private theorem fact1358 : BaireSpace (sp23) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp49)))
private theorem fact1359 : T0Space (sp23) :=
  propLogic18 _ _ fact503 («conditional_rule.closed-extension-t0» (X := (sp49)))
private theorem fact1360 : TopologyByExample.TDSpace (sp59) :=
  propLogic18 _ _ fact504 («conditional_rule.closed-extension-t-d» (X := (sp75)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1361 : Nonempty (sp75) := by
  have h2882 : Nonempty (Circle × Circle) := condition893
  let : Nonempty (Circle × Circle) := h2882
  have h2881 : Nonempty (sp75) := inferInstance
  exact h2881
private theorem fact1362 : ¬(T1Space (sp59)) :=
  have _h2883 : Nonempty (sp75) := condition1361
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp75)))
private theorem fact1363 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2886 : Nonempty (sp75) := condition1361
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp75)))
private theorem fact1364 : ¬(T2Space (sp59)) :=
  have _h2889 : Nonempty (sp75) := condition1361
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp75)))
private theorem fact1365 : TopologyByExample.DSpace (sp59) :=
  propLogic18 _ _ fact508 («conditional_rule.closed-extension-d-space» (X := (sp75)))
private theorem fact1366 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic14 _ _ fact509 («conditional_rule.closed-extension-well-filtered» (X := (sp75)))
private theorem fact1367 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic14 _ _ fact510 («conditional_rule.closed-extension-sober» (X := (sp75)))
private theorem fact1368 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ fact511 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp75)))
private theorem fact1369 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic25 _ _ _ fact512 («conditional_rule.closed-extension-scott» (X := (sp75)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic14 _ _ fact513 («conditional_rule.closed-extension-b-space» (X := (sp75)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic14 _ _ fact514 («conditional_rule.closed-extension-c-space» (X := (sp75)))
private theorem fact1372 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic18 _ _ fact515 («conditional_rule.closed-extension-core-compact» (X := (sp75)))
private theorem fact1373 : CompactSpace (sp59) :=
  propLogic18 _ _ fact516 («conditional_rule.closed-extension-compact» (X := (sp75)))
private theorem fact1374 : LocallyCompactSpace (sp59) :=
  propLogic18 _ _ fact517 («conditional_rule.closed-extension-locally-compact» (X := (sp75)))
private theorem fact1375 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ fact518 («conditional_rule.closed-extension-compact-open-basis» (X := (sp75)))
private theorem fact1376 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic18 _ _ fact519 («conditional_rule.closed-extension-coherent» (X := (sp75)))
private theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic14 _ _ fact520 («conditional_rule.closed-extension-noetherian» (X := (sp75)))
private theorem fact1378 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2918 : Nonempty (sp75) := condition1361
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp75)))
private theorem fact1379 : ¬(Finite (sp59)) :=
  propLogic14 _ _ fact522 («conditional_rule.closed-extension-finite» (X := (sp75)))
private theorem fact1380 : ¬(Countable (sp59)) :=
  propLogic14 _ _ fact523 («conditional_rule.closed-extension-countable» (X := (sp75)))
private theorem fact1381 : FirstCountableTopology (sp59) :=
  propLogic18 _ _ fact524 («conditional_rule.closed-extension-first-countable» (X := (sp75)))
private theorem fact1382 : SecondCountableTopology (sp59) :=
  propLogic18 _ _ fact525 («conditional_rule.closed-extension-second-countable» (X := (sp75)))
private theorem fact1383 : BaireSpace (sp59) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp75)))
private theorem fact1384 : T0Space (sp59) :=
  propLogic18 _ _ fact527 («conditional_rule.closed-extension-t0» (X := (sp75)))
private theorem fact1385 : ¬(TopologyByExample.TDSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact249 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1386 : ¬(T1Space (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1092 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1387 : ¬(TopologyByExample.KCSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1080 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1388 : ¬(T2Space (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1094 («conditional_rule.sum-t2» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1389 : TopologyByExample.DSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact1725 Shared03.fact219 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1390 : TopologyByExample.WellFilteredSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact1736 Shared03.fact1059 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1391 : TopologyByExample.SoberSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact1729 Shared03.fact1058 («conditional_rule.sum-sober» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1392 : ¬(AlexandrovDiscrete (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1052 («conditional_rule.sum-alexandrov» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1393 : ¬(TopologyByExample.ScottTopologySpace (sp72)) :=
  propLogic35 _ _ _ fact463 («conditional_rule.sum-scott» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1394 : ¬(TopologyByExample.BSpace (sp72)) :=
  propLogic35 _ _ _ fact319 («conditional_rule.sum-b-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : ¬(TopologyByExample.CSpace (sp72)) :=
  propLogic35 _ _ _ fact321 («conditional_rule.sum-c-space» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : TopologyByExample.CoreCompactSpace (sp72) :=
  propLogic83 _ _ _ Shared03.fact1789 Shared03.fact210 («conditional_rule.sum-core-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : CompactSpace (sp72) :=
  propLogic83 _ _ _ Shared03.fact1785 Shared03.fact286 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : LocallyCompactSpace (sp72) :=
  propLogic83 _ _ _ fact55 Shared03.fact209 («conditional_rule.sum-locally-compact» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : ¬(PrespectralSpace (sp72)) :=
  propLogic35 _ _ _ fact58 («conditional_rule.sum-compact-open-basis» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : TopologyByExample.CoherentSpace (sp72) :=
  propLogic83 _ _ _ Shared02.fact1714 Shared03.fact1423 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace (sp72)) :=
  propLogic35 _ _ _ fact61 («conditional_rule.sum-noetherian» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1402 : ¬(ZeroDimensionalSpace (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1099 («conditional_rule.sum-zero-dimensional» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : ¬(Finite (sp72)) :=
  propLogic38 _ _ _ Shared03.fact1077 («conditional_rule.sum-finite» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1404 : ¬(Countable (sp72)) :=
  propLogic35 _ _ _ Shared02.fact1722 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : FirstCountableTopology (sp72) :=
  propLogic83 _ _ _ Shared03.fact1797 Shared03.fact229 («conditional_rule.sum-first-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1406 : SecondCountableTopology (sp72) :=
  propLogic83 _ _ _ fact404 Shared03.fact228 («conditional_rule.sum-second-countable» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : BaireSpace (sp72) :=
  propLogic83 _ _ _ Shared03.fact1782 Shared02.fact1487 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1408 : T0Space (sp72) :=
  propLogic83 _ _ _ Shared03.fact1812 Shared03.fact254 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic14 _ _ fact544 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1410 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h2984 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h2984
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1411 : Nonempty (sp6) := by
  have h2985 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  let : Nonempty TopologyByExample.NatTopScottSpace := h2985
  have h2983 : Nonempty (sp6) := inferInstance
  exact h2983
private theorem fact1412 : ¬(T1Space (sp0)) :=
  have _h2986 : Nonempty (sp6) := condition1411
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1413 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2989 : Nonempty (sp6) := condition1411
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1414 : ¬(T2Space (sp0)) :=
  have _h2992 : Nonempty (sp6) := condition1411
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1415 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic14 _ _ fact549 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1416 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic14 _ _ fact551 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1417 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic14 _ _ fact553 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1418 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ fact554 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1419 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic25 _ _ _ fact556 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1420 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic14 _ _ fact558 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1421 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic14 _ _ fact560 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1422 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic18 _ _ fact562 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1423 : ¬(CompactSpace (sp0)) :=
  propLogic14 _ _ fact564 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1424 : LocallyCompactSpace (sp0) :=
  propLogic18 _ _ fact566 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1425 : PrespectralSpace (sp0) :=
  propLogic18 _ _ fact568 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1426 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic14 _ _ fact570 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1427 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic14 _ _ fact572 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1428 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h3021 : Nonempty (sp6) := condition1411
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1429 : ¬(Finite (sp0)) :=
  propLogic14 _ _ fact574 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1430 : Countable (sp0) :=
  propLogic18 _ _ fact576 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1431 : FirstCountableTopology (sp0) :=
  propLogic18 _ _ fact578 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1432 : SecondCountableTopology (sp0) :=
  propLogic18 _ _ fact580 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1433 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1434 : T0Space (sp0) :=
  propLogic18 _ _ fact584 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1435 : TopologyByExample.TDSpace (sp14) :=
  propLogic18 _ _ fact585 («conditional_rule.closed-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1436 : Nonempty (sp37) := by
  have h3039 : Nonempty TopologyByExample.KhalimskyLine := condition706
  let : Nonempty TopologyByExample.KhalimskyLine := h3039
  have h3038 : Nonempty (sp37) := inferInstance
  exact h3038
private theorem fact1437 : ¬(T1Space (sp14)) :=
  have _h3040 : Nonempty (sp37) := condition1436
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3043 : Nonempty (sp37) := condition1436
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1439 : ¬(T2Space (sp14)) :=
  have _h3046 : Nonempty (sp37) := condition1436
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1440 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic14 _ _ fact548 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic14 _ _ fact550 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic14 _ _ fact552 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic13 _ _ fact589 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact555 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ fact557 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ fact559 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic18 _ _ fact561 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1448 : ¬(CompactSpace (sp14)) :=
  propLogic14 _ _ fact563 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1449 : LocallyCompactSpace (sp14) :=
  propLogic18 _ _ fact565 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1450 : PrespectralSpace (sp14) :=
  propLogic18 _ _ fact567 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1451 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic14 _ _ fact569 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic14 _ _ fact571 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3075 : Nonempty (sp37) := condition1436
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1454 : ¬(Finite (sp14)) :=
  propLogic14 _ _ fact591 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1455 : Countable (sp14) :=
  propLogic18 _ _ fact575 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1456 : FirstCountableTopology (sp14) :=
  propLogic18 _ _ fact577 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1457 : SecondCountableTopology (sp14) :=
  propLogic18 _ _ fact579 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1458 : BaireSpace (sp14) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1459 : T0Space (sp14) :=
  propLogic18 _ _ fact583 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1460 : ¬(TopologyByExample.TDSpace (sp61)) :=
  have _h3091 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3092 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact249 («conditional_rule.product-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic12 _ _ _ fact1460 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1462 : ¬(T1Space (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1383 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1463 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1464 : ¬(T2Space (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1388 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1465 : TopologyByExample.DSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1833 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : TopologyByExample.DSpace (sp29) :=
  propLogic66 _ _ _ Shared03.fact1373 fact1465 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1467 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1842 Shared03.fact1059 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic66 _ _ _ Shared02.fact575 fact1467 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1469 : TopologyByExample.SoberSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1838 Shared03.fact1058 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : TopologyByExample.SoberSpace (sp29) :=
  propLogic66 _ _ _ Shared02.fact569 fact1469 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1471 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h3115 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3116 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact1052 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic12 _ _ _ fact1471 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h3121 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3122 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic77 _ _ _ _ _ Shared03.fact1837 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic12 _ _ _ fact1473 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h3127 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3128 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic19 _ _ _ Shared03.fact1823 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1476 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic12 _ _ _ fact1475 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h3133 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3134 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic19 _ _ _ Shared03.fact1822 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1478 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic12 _ _ _ fact1477 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1479 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1830 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1480 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic66 _ _ _ Shared03.fact1325 fact1479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1481 : ¬(CompactSpace (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1321 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1482 : LocallyCompactSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1829 Shared03.fact209 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1483 : LocallyCompactSpace (sp29) :=
  propLogic66 _ _ _ Shared03.fact1324 fact1482 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1484 : PrespectralSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1828 Shared03.fact1426 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1485 : PrespectralSpace (sp29) :=
  propLogic66 _ _ _ Shared03.fact1353 fact1484 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1486 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h3153 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3154 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic16 _ _ _ _ _ Shared03.fact1826 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1487 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic12 _ _ _ fact1486 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1488 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1332 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1489 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1490 : ¬(Finite (sp29)) :=
  propLogic19 _ _ _ Shared03.fact1360 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1491 : Countable (sp61) :=
  propLogic17 _ _ _ Shared03.fact1832 Shared03.fact227 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : Countable (sp29) :=
  propLogic66 _ _ _ Shared03.fact1327 fact1491 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1493 : FirstCountableTopology (sp61) :=
  propLogic17 _ _ _ Shared03.fact1834 Shared03.fact229 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1494 : FirstCountableTopology (sp29) :=
  propLogic66 _ _ _ Shared03.fact1362 fact1493 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1495 : SecondCountableTopology (sp61) :=
  propLogic17 _ _ _ Shared03.fact1831 Shared03.fact228 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1496 : SecondCountableTopology (sp29) :=
  propLogic66 _ _ _ Shared03.fact1376 fact1495 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1497 : BaireSpace (sp61) :=
  have _h3177 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3178 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic71 _ _ _ _ _ _ _ Shared03.fact1825 Shared03.fact209 Shared03.fact1059 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1498 : BaireSpace (sp29) :=
  propLogic66 _ _ _ Shared03.fact1347 fact1497 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1499 : T0Space (sp61) :=
  propLogic17 _ _ _ Shared03.fact1839 Shared03.fact254 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1500 : T0Space (sp29) :=
  propLogic66 _ _ _ Shared03.fact1338 fact1499 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp61)))
private theorem fact1501 : TopologyByExample.TDSpace (sp62) :=
  propLogic83 _ _ _ Shared02.fact571 Shared03.fact1821 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1502 : ¬(T1Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1383 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1504 : ¬(T2Space (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1388 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1505 : TopologyByExample.DSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1373 Shared03.fact1833 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1506 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic83 _ _ _ Shared02.fact575 Shared03.fact1842 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1507 : TopologyByExample.SoberSpace (sp62) :=
  propLogic83 _ _ _ Shared02.fact569 Shared03.fact1838 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1820 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1837 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1823 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1822 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1325 Shared03.fact1830 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1513 : ¬(CompactSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1321 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1514 : LocallyCompactSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1324 Shared03.fact1829 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1515 : PrespectralSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1353 Shared03.fact1828 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1516 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  propLogic38 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1332 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1519 : ¬(Finite (sp62)) :=
  propLogic35 _ _ _ Shared03.fact1360 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1520 : Countable (sp62) :=
  propLogic83 _ _ _ Shared03.fact1327 Shared03.fact1832 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1521 : FirstCountableTopology (sp62) :=
  propLogic83 _ _ _ Shared03.fact1362 Shared03.fact1834 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1522 : SecondCountableTopology (sp62) :=
  propLogic83 _ _ _ Shared03.fact1376 Shared03.fact1831 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1523 : BaireSpace (sp62) :=
  propLogic83 _ _ _ Shared03.fact1347 Shared03.fact1825 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1524 : T0Space (sp62) :=
  propLogic83 _ _ _ Shared03.fact1338 Shared03.fact1839 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1525 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1526 : ¬(T1Space (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1496 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1527 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1481 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1528 : ¬(T2Space (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1497 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1529 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1477 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1530 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1498 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1493 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic34 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1533 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact771 Shared03.fact1489 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic34 _ _ _ Shared03.fact1344 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact1358 Shared03.fact1473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1537 : ¬(CompactSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1468 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1538 : LocallyCompactSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact1357 Shared03.fact1483 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1539 : PrespectralSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact1355 Shared03.fact1471 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1540 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1466 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1485 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1499 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1543 : ¬(Finite (sp3)) :=
  propLogic36 _ _ _ Shared03.fact1478 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1544 : Countable (sp3) :=
  propLogic37 _ _ _ fact622 Shared03.fact1476 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1545 : FirstCountableTopology (sp3) :=
  propLogic37 _ _ _ Shared03.fact762 Shared03.fact1480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1546 : SecondCountableTopology (sp3) :=
  propLogic37 _ _ _ Shared03.fact761 Shared03.fact1492 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1547 : BaireSpace (sp3) :=
  propLogic37 _ _ _ Shared03.fact1348 Shared03.fact1464 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1548 : T0Space (sp3) :=
  propLogic37 _ _ _ Shared03.fact784 Shared03.fact1495 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
private theorem fact1549 : ¬(T1Space (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1091 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1076 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1551 : ¬(T2Space (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1096 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1552 : TopologyByExample.DSpace (sp17) :=
  propLogic37 _ _ _ Shared00.fact1784 Shared03.fact1487 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1553 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic37 _ _ _ Shared00.fact995 Shared00.fact1098 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1554 : TopologyByExample.SoberSpace (sp17) :=
  propLogic37 _ _ _ Shared00.fact994 Shared00.fact1083 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1555 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1099 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1556 : ¬(Finite (sp17)) :=
  propLogic36 _ _ _ Shared00.fact1068 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1557 : BaireSpace (sp17) :=
  propLogic37 _ _ _ Shared03.fact1348 Shared03.fact1463 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact1558 : TopologyByExample.TDSpace (sp43) :=
  propLogic18 _ _ fact632 («conditional_rule.closed-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1559 : Nonempty (CofiniteTopology ℕ) := by
  have h3304 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3304
  have h3303 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3304
    exact (inferInstance))
  exact h3303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1560 : Nonempty (sp70) := by
  have h3305 : Nonempty (CofiniteTopology ℕ) := condition1559
  let : Nonempty (CofiniteTopology ℕ) := h3305
  have h3302 : Nonempty (sp70) := inferInstance
  exact h3302
private theorem fact1561 : ¬(T1Space (sp43)) :=
  have _h3306 : Nonempty (sp70) := condition1560
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1562 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3309 : Nonempty (sp70) := condition1560
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1563 : ¬(T2Space (sp43)) :=
  have _h3312 : Nonempty (sp70) := condition1560
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1564 : TopologyByExample.DSpace (sp43) :=
  propLogic18 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1565 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic14 _ _ fact637 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1566 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic14 _ _ fact638 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1567 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic13 _ _ fact639 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1568 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic25 _ _ _ fact640 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1569 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic14 _ _ fact641 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1570 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic14 _ _ fact642 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1571 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic18 _ _ fact643 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1572 : CompactSpace (sp43) :=
  propLogic18 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1573 : LocallyCompactSpace (sp43) :=
  propLogic18 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1574 : PrespectralSpace (sp43) :=
  propLogic18 _ _ fact646 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1575 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic14 _ _ fact647 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1576 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic14 _ _ fact648 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1577 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3341 : Nonempty (sp70) := condition1560
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1578 : ¬(Finite (sp43)) :=
  propLogic14 _ _ fact650 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1579 : Countable (sp43) :=
  propLogic18 _ _ fact651 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1580 : FirstCountableTopology (sp43) :=
  propLogic18 _ _ fact652 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1581 : SecondCountableTopology (sp43) :=
  propLogic18 _ _ fact653 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1582 : BaireSpace (sp43) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1583 : T0Space (sp43) :=
  propLogic18 _ _ fact655 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1584 : ¬(T1Space (sp61)) :=
  have _h3356 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3357 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact1092 («conditional_rule.product-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3360 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3361 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic76 _ _ _ Shared03.fact1080 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1586 : ¬(T2Space (sp61)) :=
  have _h3364 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3365 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact1094 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1587 : CompactSpace (sp61) :=
  propLogic17 _ _ _ Shared03.fact1827 Shared03.fact286 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h3370 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3371 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic19 _ _ _ Shared03.fact1836 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3374 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3375 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact1099 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1590 : ¬(Finite (sp61)) :=
  have _h3378 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  have _h3379 : Nonempty TopologyByExample.NatTopScottSpace := condition1410
  propLogic12 _ _ _ Shared03.fact1077 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1591 : TopologyByExample.TDSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1821 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1592 : ¬(T1Space (sp65)) :=
  have _h3384 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1593 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3387 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1594 : ¬(T2Space (sp65)) :=
  have _h3390 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1595 : TopologyByExample.DSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1833 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1596 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1842 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1597 : TopologyByExample.SoberSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1838 («conditional_rule.open-extension-sober» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1598 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic27 _ _ Shared03.fact1820 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1599 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic27 _ _ Shared03.fact1837 («conditional_rule.open-extension-scott» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1600 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic27 _ _ Shared03.fact1823 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1601 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic27 _ _ Shared03.fact1822 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1602 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1830 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1603 : CompactSpace (sp65) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1604 : LocallyCompactSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1829 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1605 : PrespectralSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1828 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1606 : ¬(TopologyByExample.CoherentSpace (sp65)) :=
  propLogic27 _ _ Shared03.fact1826 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1607 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic27 _ _ Shared03.fact1836 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1608 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3419 : Nonempty TopologyByExample.TwoLimitSequence := condition166
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1609 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ Shared03.fact1826 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1610 : ¬(Finite TopologyByExample.TwoLimitSequence) :=
  propLogic23 _ _ fact1609 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1611 : ¬(Finite (sp65)) :=
  propLogic27 _ _ fact1610 («conditional_rule.open-extension-finite» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1612 : Countable (sp65) :=
  propLogic29 _ _ Shared03.fact1832 («conditional_rule.open-extension-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1613 : FirstCountableTopology (sp65) :=
  propLogic29 _ _ Shared03.fact1834 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1614 : SecondCountableTopology (sp65) :=
  propLogic29 _ _ Shared03.fact1831 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1615 : BaireSpace (sp65) :=
  propLogic29 _ _ Shared03.fact1825 («conditional_rule.open-extension-baire» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1616 : T0Space (sp65) :=
  propLogic29 _ _ Shared03.fact1839 («conditional_rule.open-extension-t0» (X := (TopologyByExample.TwoLimitSequence)))
private theorem fact1617 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact1653 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1618 : ¬(T1Space (sp20)) :=
  propLogic19 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic19 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1620 : ¬(T2Space (sp20)) :=
  propLogic19 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1621 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1660 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic12 _ _ _ Shared02.fact1667 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic12 _ _ _ Shared01.fact1619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1625 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact770 Shared02.fact1664 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact1622 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact1624 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact297 Shared01.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1629 : CompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact284 Shared01.fact1632 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1630 : LocallyCompactSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact296 Shared01.fact1647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1631 : PrespectralSpace (sp20) :=
  propLogic66 _ _ _ Shared02.fact1111 Shared01.fact1635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1632 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic19 _ _ _ Shared03.fact279 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic19 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic19 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1635 : ¬(Finite (sp20)) :=
  propLogic19 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1636 : Countable (sp48) :=
  propLogic66 _ _ _ fact622 Shared03.fact1009 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1637 : Countable (sp20) :=
  propLogic66 _ _ _ Shared03.fact305 fact1636 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1638 : FirstCountableTopology (sp20) :=
  propLogic66 _ _ _ Shared03.fact760 Shared02.fact1662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1639 : SecondCountableTopology (sp20) :=
  propLogic66 _ _ _ Shared03.fact775 Shared01.fact1651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1640 : BaireSpace (sp20) :=
  propLogic66 _ _ _ Shared03.fact1500 Shared02.fact1656 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1641 : T0Space (sp20) :=
  propLogic66 _ _ _ Shared03.fact349 Shared02.fact1669 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp48)))
private theorem fact1642 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic38 _ _ _ Shared03.fact1341 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1643 : ¬(T1Space (sp57)) :=
  propLogic35 _ _ _ Shared03.fact1618 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1644 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic35 _ _ _ Shared02.fact1195 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1645 : ¬(T2Space (sp57)) :=
  propLogic35 _ _ _ Shared02.fact1202 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1646 : TopologyByExample.DSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact769 Shared00.fact1784 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1647 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1183 Shared00.fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1648 : TopologyByExample.SoberSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1175 Shared00.fact994 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1649 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic38 _ _ _ Shared03.fact1342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1650 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic38 _ _ _ Shared03.fact1345 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1651 : CompactSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact284 Shared02.fact1534 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1652 : PrespectralSpace (sp57) :=
  propLogic83 _ _ _ Shared02.fact1111 Shared03.fact1355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1653 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic35 _ _ _ Shared03.fact328 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1654 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic35 _ _ _ Shared02.fact1207 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1655 : ¬(Finite (sp57)) :=
  propLogic35 _ _ _ Shared03.fact1653 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1656 : Countable (sp57) :=
  propLogic83 _ _ _ Shared03.fact305 fact622 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1657 : BaireSpace (sp57) :=
  propLogic83 _ _ _ Shared03.fact1500 Shared03.fact1348 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1658 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic12 _ _ _ Shared01.fact1653 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1659 : ¬(T1Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1383 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1661 : ¬(T2Space (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1388 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1662 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1660 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1663 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1664 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic12 _ _ _ Shared02.fact1667 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1665 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic12 _ _ _ Shared01.fact1619 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1666 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1374 Shared02.fact1664 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1667 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic12 _ _ _ Shared01.fact1622 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1668 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic12 _ _ _ Shared01.fact1624 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1669 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1325 Shared01.fact1640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1670 : ¬(CompactSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1321 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1671 : LocallyCompactSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1324 Shared01.fact1647 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1672 : PrespectralSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1353 Shared01.fact1635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1315 Shared02.fact1658 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1332 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1367 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1676 : ¬(Finite (sp19)) :=
  propLogic19 _ _ _ Shared03.fact1360 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1677 : Countable (sp19) :=
  propLogic66 _ _ _ Shared03.fact1327 fact1636 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1678 : FirstCountableTopology (sp19) :=
  propLogic66 _ _ _ Shared03.fact1362 Shared02.fact1662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1679 : SecondCountableTopology (sp19) :=
  propLogic66 _ _ _ Shared03.fact1376 Shared01.fact1651 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1680 : BaireSpace (sp19) :=
  propLogic66 _ _ _ Shared03.fact1347 Shared02.fact1656 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1681 : T0Space (sp19) :=
  propLogic66 _ _ _ Shared03.fact1338 Shared02.fact1669 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1682 : TopologyByExample.DSpace (sp55) :=
  propLogic83 _ _ _ Shared03.fact1373 Shared00.fact1784 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1683 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic83 _ _ _ Shared02.fact575 Shared00.fact995 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1684 : TopologyByExample.SoberSpace (sp55) :=
  propLogic83 _ _ _ Shared02.fact569 Shared00.fact994 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1685 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic83 _ _ _ Shared03.fact1315 Shared03.fact1717 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1686 : Countable (sp55) :=
  propLogic83 _ _ _ Shared03.fact1327 fact622 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1687 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic14 _ _ fact1658 («conditional_rule.open-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1688 : Nonempty (sp19) := by
  have h3581 : Nonempty TopologyByExample.KhalimskyLine := condition706
  let : Nonempty TopologyByExample.KhalimskyLine := h3581
  have h3580 : Nonempty (sp19) := inferInstance
  exact h3580
private theorem fact1689 : ¬(T1Space (sp5)) :=
  have _h3582 : Nonempty (sp19) := condition1688
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact1690 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h3585 : Nonempty (sp19) := condition1688
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact1691 : ¬(T2Space (sp5)) :=
  have _h3588 : Nonempty (sp19) := condition1688
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact1692 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic14 _ _ fact1662 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact1693 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic14 _ _ fact1663 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact1694 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic14 _ _ fact1664 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact1695 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic14 _ _ fact1665 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact1696 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic18 _ _ fact1666 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact1697 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic14 _ _ fact1667 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact1698 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic14 _ _ fact1668 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact1699 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic18 _ _ fact1669 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact1700 : CompactSpace (sp5) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact1701 : LocallyCompactSpace (sp5) :=
  propLogic18 _ _ fact1671 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact1702 : PrespectralSpace (sp5) :=
  propLogic18 _ _ fact1672 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact1703 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic18 _ _ fact1673 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic14 _ _ fact1674 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact1705 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h3617 : Nonempty (sp19) := condition1688
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact1706 : ¬(Finite (sp5)) :=
  propLogic14 _ _ fact1676 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact1707 : Countable (sp5) :=
  propLogic18 _ _ fact1677 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact1708 : FirstCountableTopology (sp5) :=
  propLogic18 _ _ fact1678 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact1709 : SecondCountableTopology (sp5) :=
  propLogic18 _ _ fact1679 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact1710 : BaireSpace (sp5) :=
  propLogic18 _ _ fact1680 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact1711 : T0Space (sp5) :=
  propLogic18 _ _ fact1681 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact1712 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic14 _ _ Shared03.fact1378 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1713 : Nonempty (sp55) := by
  have h3635 : Nonempty TopologyByExample.KhalimskyLine := condition706
  let : Nonempty TopologyByExample.KhalimskyLine := h3635
  have h3634 : Nonempty (sp55) := inferInstance
  exact h3634
private theorem fact1714 : ¬(T1Space (sp34)) :=
  have _h3636 : Nonempty (sp55) := condition1713
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1715 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3639 : Nonempty (sp55) := condition1713
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1716 : ¬(T2Space (sp34)) :=
  have _h3642 : Nonempty (sp55) := condition1713
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1717 : TopologyByExample.DSpace (sp34) :=
  propLogic18 _ _ fact1682 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1718 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic18 _ _ fact1683 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1719 : TopologyByExample.SoberSpace (sp34) :=
  propLogic18 _ _ fact1684 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1720 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic14 _ _ Shared03.fact1343 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1721 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic18 _ _ Shared03.fact1375 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1722 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic14 _ _ Shared03.fact1346 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1723 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic14 _ _ Shared03.fact1350 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1724 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic18 _ _ Shared03.fact1359 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1725 : CompactSpace (sp34) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1726 : LocallyCompactSpace (sp34) :=
  propLogic18 _ _ Shared03.fact1370 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1727 : PrespectralSpace (sp34) :=
  propLogic18 _ _ Shared03.fact1356 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1728 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic18 _ _ fact1685 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1729 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic14 _ _ Shared03.fact1371 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1730 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3671 : Nonempty (sp55) := condition1713
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1731 : ¬(Finite (sp34)) :=
  propLogic14 _ _ Shared03.fact1361 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1732 : Countable (sp34) :=
  propLogic18 _ _ fact1686 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1733 : FirstCountableTopology (sp34) :=
  propLogic18 _ _ Shared03.fact1363 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1734 : SecondCountableTopology (sp34) :=
  propLogic18 _ _ Shared03.fact1377 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1735 : BaireSpace (sp34) :=
  propLogic18 _ _ Shared03.fact1349 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1736 : T0Space (sp34) :=
  propLogic18 _ _ Shared03.fact1379 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1737 : TopologicalSpace.NoetherianSpace (sp48) :=
  propLogic66 _ _ _ Shared03.fact1354 Shared03.fact1272 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1738 : TopologyByExample.TDSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact25 Shared03.fact1821 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1739 : T1Space (sp18) :=
  propLogic83 _ _ _ Shared02.fact15 Shared03.fact1817 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact20 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1741 : ¬(T2Space (sp18)) :=
  propLogic35 _ _ _ Shared02.fact30 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1742 : TopologyByExample.DSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact16 Shared03.fact1833 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1743 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact19 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1744 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact24 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1745 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic35 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1746 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact23 («conditional_rule.sum-scott» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1747 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact7 («conditional_rule.sum-b-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1748 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact6 («conditional_rule.sum-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1749 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact13 Shared03.fact1830 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1750 : CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ Shared03.fact289 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact1751 : CompactSpace (sp18) :=
  propLogic83 _ _ _ fact1750 Shared03.fact1827 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1752 : LocallyCompactSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact21 Shared03.fact1829 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1753 : PrespectralSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact10 Shared03.fact1828 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1754 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic38 _ _ _ Shared03.fact1826 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1755 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact22 («conditional_rule.sum-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1756 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic35 _ _ _ Shared02.fact32 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1757 : ¬(Finite (sp18)) :=
  propLogic35 _ _ _ Shared02.fact17 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1758 : Countable (sp18) :=
  propLogic83 _ _ _ Shared02.fact4 Shared03.fact1832 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1759 : ¬(FirstCountableTopology (sp18)) :=
  propLogic35 _ _ _ Shared02.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1760 : ¬(SecondCountableTopology (sp18)) :=
  propLogic35 _ _ _ Shared02.fact5 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1761 : BaireSpace (sp18) :=
  propLogic83 _ _ _ Shared02.fact8 Shared03.fact1825 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1762 : T0Space (sp18) :=
  propLogic83 _ _ _ Shared02.fact27 Shared03.fact1839 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) (Y := (TopologyByExample.TwoLimitSequence)))
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact19, fact23, fact24, fact28, fact29, fact30, fact31, fact32, fact33, fact35, fact37, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true fact19) (dec_false fact23) (dec_true fact24) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact35) (dec_false fact37) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact41, realises44⟩
-- 00000000000111010000000: sum(torus, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness98 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact56, fact59, fact60, fact62, fact63, fact64, fact65, fact66, fact67, fact68⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises98 : Core.studyRow ((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47104 : Nat).testBit i.val) :=
  Core.mk_realises 47104 (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_true fact56) (dec_false fact59) (dec_true fact60) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow98 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47104 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact69, realises98⟩
-- 10000000000111010000000: sum(torus, product(cofinite-reals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness99 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises99 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (47105 : Nat).testBit i.val) :=
  Core.mk_realises 47105 (dec_true fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow99 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47105 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact93, realises99⟩
-- 00001000000111010000000: sum(torus, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness100 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises100 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (47120 : Nat).testBit i.val) :=
  Core.mk_realises 47120 (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_true fact105) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_true fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow100 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47120 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact117, realises100⟩
-- 11001000000111010000000: sum(torus, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness102 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises102 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (47123 : Nat).testBit i.val) :=
  Core.mk_realises 47123 (dec_true fact118) (dec_true fact119) (dec_false fact120) (dec_false fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_true fact129) (dec_true fact130) (dec_true fact131) (dec_false fact132) (dec_true fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow102 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (47123 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact141, realises102⟩
-- 00000000000000000001000: sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness131 : (¬(TopologyByExample.TDSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises131 : Core.studyRow ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (524288 : Nat).testBit i.val) :=
  Core.mk_realises 524288 (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow131 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact165, realises131⟩
-- 00001000000000000001000: product(two-limit-sequence, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness133 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises133 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (524304 : Nat).testBit i.val) :=
  Core.mk_realises 524304 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_true fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow133 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524304 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, fact191, realises133⟩
-- 00000000000010000001000: open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness144 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact192, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises144 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (528384 : Nat).testBit i.val) :=
  Core.mk_realises 528384 (dec_false fact192) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow144 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact216, realises144⟩
-- 00001000000010000001000: open-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness146 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact217, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises146 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (528400 : Nat).testBit i.val) :=
  Core.mk_realises 528400 (dec_false fact217) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_true fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow146 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528400 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact241, realises146⟩
-- 11001000000111100001000: product(two-limit-sequence, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨Shared01.fact1309, Shared01.fact1312, Shared01.fact1301, Shared01.fact1313, Shared01.fact1298, Shared01.fact1314, Shared01.fact1307, Shared01.fact1279, Shared01.fact1305, Shared01.fact1280, Shared01.fact1282, Shared01.fact1291, Shared01.fact1286, Shared01.fact1302, Shared01.fact1288, Shared01.fact1284, Shared01.fact1304, Shared01.fact1315, Shared01.fact1299, Shared01.fact1295, Shared01.fact1300, Shared01.fact1306, Shared01.fact1281⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (555027 : Nat).testBit i.val) :=
  Core.mk_realises 555027 (dec_true Shared01.fact1309) (dec_true Shared01.fact1312) (dec_false Shared01.fact1301) (dec_false Shared01.fact1313) (dec_true Shared01.fact1298) (dec_false Shared01.fact1314) (dec_false Shared01.fact1307) (dec_false Shared01.fact1279) (dec_false Shared01.fact1305) (dec_false Shared01.fact1280) (dec_false Shared01.fact1282) (dec_true Shared01.fact1291) (dec_true Shared01.fact1286) (dec_true Shared01.fact1302) (dec_true Shared01.fact1288) (dec_false Shared01.fact1284) (dec_false Shared01.fact1304) (dec_false Shared01.fact1315) (dec_false Shared01.fact1299) (dec_true Shared01.fact1295) (dec_false Shared01.fact1300) (dec_false Shared01.fact1306) (dec_false Shared01.fact1281)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (555027 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared01.fact1311, realises165⟩
-- 00000000100101000000100: sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness232 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact242, fact243, fact244, fact245, Shared03.fact1690, Shared03.fact1706, Shared03.fact1702, fact246, Shared03.fact1698, fact247, fact249, fact251, fact252, fact254, fact255, Shared03.fact1689, fact256, fact257, fact258, fact259, Shared03.fact1693, Shared03.fact1701, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises232 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  Core.mk_realises 1059072 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false Shared03.fact1690) (dec_false Shared03.fact1706) (dec_false Shared03.fact1702) (dec_false fact246) (dec_true Shared03.fact1698) (dec_false fact247) (dec_false fact249) (dec_true fact251) (dec_false fact252) (dec_true fact254) (dec_false fact255) (dec_false Shared03.fact1689) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_true Shared03.fact1693) (dec_false Shared03.fact1701) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow232 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1059072 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, Shared03.fact1705, realises232⟩
-- 00000000100111000000100: open-extension(sum(real-scott, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness240 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))) := ⟨fact261, fact264, fact265, fact266, Shared00.fact758, Shared00.fact812, Shared00.fact802, fact267, Shared00.fact790, fact268, fact269, fact270, Shared00.fact755, fact271, fact272, Shared00.fact754, fact273, fact274, fact275, fact276, Shared00.fact771, Shared00.fact797, fact277⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises240 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  Core.mk_realises 1063168 (dec_false fact261) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false Shared00.fact758) (dec_false Shared00.fact812) (dec_false Shared00.fact802) (dec_false fact267) (dec_true Shared00.fact790) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_true Shared00.fact755) (dec_true fact271) (dec_false fact272) (dec_false Shared00.fact754) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true Shared00.fact771) (dec_false Shared00.fact797) (dec_false fact277)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow240 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1063168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))), inferInstance, Shared00.fact810, realises240⟩
-- 00000000100101100000100: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness248 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) := ⟨fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact287, fact288, fact290, fact291, fact292, fact294, fact295, fact297, fact298, fact300, fact301, fact302, fact304, fact305, fact306, fact307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises248 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  Core.mk_realises 1075456 (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_true fact288) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact294) (dec_true fact295) (dec_true fact297) (dec_false fact298) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow248 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact308, realises248⟩
-- 10000000000111010000100: sum(torus, product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness288 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact317, fact318, fact320, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises288 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  Core.mk_realises 1095681 (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact317) (dec_false fact318) (dec_false fact320) (dec_false fact322) (dec_true fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_true fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow288 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095681 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact335, realises288⟩
-- 00000000100101110000100: sum(discrete-reals, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness300 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact336, fact338, fact340, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact357, fact358, fact359, fact360, fact361, fact362⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises300 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  Core.mk_realises 1108224 (dec_false fact336) (dec_false fact338) (dec_false fact340) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_true fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_true fact352) (dec_true fact353) (dec_true fact354) (dec_false fact355) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow300 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1108224 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact363, realises300⟩
-- 00000000100101000000110: sum(real-scott, sum(poset-two-zeros, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness344 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact364, fact365, fact366, fact367, Shared03.fact756, Shared03.fact788, Shared03.fact782, fact368, Shared03.fact773, fact369, fact371, fact373, fact374, fact376, fact377, Shared03.fact752, fact378, fact379, fact380, fact381, Shared03.fact764, Shared03.fact777, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises344 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  Core.mk_realises 3156224 (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false Shared03.fact756) (dec_false Shared03.fact788) (dec_false Shared03.fact782) (dec_false fact368) (dec_true Shared03.fact773) (dec_false fact369) (dec_false fact371) (dec_true fact373) (dec_false fact374) (dec_true fact376) (dec_false fact377) (dec_false Shared03.fact752) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true Shared03.fact764) (dec_true Shared03.fact777) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow344 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3156224 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared03.fact786, realises344⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1412, Shared03.fact1417, Shared00.fact1231, Shared00.fact1242, Shared03.fact1403, Shared01.fact213, Shared01.fact203, Shared01.fact144, Shared01.fact194, Shared01.fact146, Shared01.fact152, Shared03.fact1397, Shared02.fact1392, Shared00.fact1232, Shared01.fact162, Shared01.fact155, Shared01.fact191, Shared00.fact1244, Shared01.fact181, Shared01.fact175, Shared03.fact1406, Shared01.fact198, Shared00.fact1217⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared03.fact1412) (dec_false Shared03.fact1417) (dec_false Shared00.fact1231) (dec_false Shared00.fact1242) (dec_false Shared03.fact1403) (dec_false Shared01.fact213) (dec_false Shared01.fact203) (dec_false Shared01.fact144) (dec_false Shared01.fact194) (dec_false Shared01.fact146) (dec_false Shared01.fact152) (dec_true Shared03.fact1397) (dec_true Shared02.fact1392) (dec_true Shared00.fact1232) (dec_false Shared01.fact162) (dec_false Shared01.fact155) (dec_false Shared01.fact191) (dec_false Shared00.fact1244) (dec_false Shared01.fact181) (dec_false Shared01.fact175) (dec_true Shared03.fact1406) (dec_true Shared01.fact198) (dec_false Shared00.fact1217)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1415, realises348⟩
-- 10001000000111000000110: sum(torus, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness350 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact405, fact406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises350 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  Core.mk_realises 3160081 (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact394) (dec_true fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_true fact405) (dec_false fact406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow350 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160081 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact407, realises350⟩
-- 11001000000111000000110: sum(torus, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness351 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises351 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  Core.mk_realises 3160083 (dec_true fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_true fact419) (dec_true fact420) (dec_true fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow351 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160083 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact431, realises351⟩
-- 00000000100111000000110: open-extension(sum(real-scott, sum(poset-two-zeros, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness352 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact432, fact434, fact435, fact436, Shared03.fact757, Shared03.fact789, Shared03.fact783, fact437, Shared03.fact774, fact438, fact439, fact440, Shared03.fact754, fact441, fact442, Shared03.fact753, fact443, fact444, fact445, fact446, Shared03.fact765, Shared03.fact778, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises352 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  Core.mk_realises 3160320 (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false Shared03.fact757) (dec_false Shared03.fact789) (dec_false Shared03.fact783) (dec_false fact437) (dec_true Shared03.fact774) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_true Shared03.fact754) (dec_true fact441) (dec_false fact442) (dec_false Shared03.fact753) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true Shared03.fact765) (dec_true Shared03.fact778) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow352 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, Shared03.fact787, realises352⟩
-- 00000000100101010000110: sum(real-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness392 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared03.fact1733, fact448, fact449, fact450, Shared03.fact1726, Shared03.fact1735, Shared03.fact1731, Shared03.fact1709, Shared03.fact1729, Shared03.fact1712, Shared03.fact1715, Shared03.fact1725, Shared03.fact1720, Shared03.fact1728, Shared03.fact1721, Shared03.fact1718, fact451, fact452, fact453, fact454, Shared03.fact1727, Shared03.fact1730, Shared03.fact1714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises392 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  Core.mk_realises 3188992 (dec_false Shared03.fact1733) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false Shared03.fact1726) (dec_false Shared03.fact1735) (dec_false Shared03.fact1731) (dec_false Shared03.fact1709) (dec_true Shared03.fact1729) (dec_false Shared03.fact1712) (dec_false Shared03.fact1715) (dec_true Shared03.fact1725) (dec_false Shared03.fact1720) (dec_true Shared03.fact1728) (dec_false Shared03.fact1721) (dec_true Shared03.fact1718) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true Shared03.fact1727) (dec_true Shared03.fact1730) (dec_false Shared03.fact1714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow392 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3188992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1734, realises392⟩
-- 10000000000111010000110: sum(torus, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness396 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises396 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  Core.mk_realises 3192833 (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_true fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_true fact477) (dec_false fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow396 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192833 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact479, realises396⟩
-- 00001000000111010000110: sum(torus, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness397 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises397 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  Core.mk_realises 3192848 (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_true fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_true fact492) (dec_true fact493) (dec_false fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_true fact501) (dec_false fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow397 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192848 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact503, realises397⟩
-- 11001000000111010000110: sum(torus, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness399 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises399 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  Core.mk_realises 3192851 (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_true fact516) (dec_true fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_false fact526)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow399 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3192851 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℕ)), inferInstance, fact527, realises399⟩
-- 00000000100111010000110: open-extension(sum(real-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness400 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact528, fact530, fact531, fact532, Shared02.fact908, Shared02.fact915, Shared02.fact913, fact533, Shared02.fact910, fact534, fact535, fact536, Shared02.fact907, fact537, fact538, Shared02.fact906, fact539, fact540, fact541, fact542, Shared02.fact909, Shared02.fact912, fact543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises400 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  Core.mk_realises 3193088 (dec_false fact528) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false Shared02.fact908) (dec_false Shared02.fact915) (dec_false Shared02.fact913) (dec_false fact533) (dec_true Shared02.fact910) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_true Shared02.fact907) (dec_true fact537) (dec_false fact538) (dec_true Shared02.fact906) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_true Shared02.fact909) (dec_true Shared02.fact912) (dec_false fact543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow400 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3193088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, Shared02.fact914, realises400⟩
-- 00000000000101100001110: sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness434 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact544, fact545, fact546, fact547, fact549, fact551, fact553, fact554, fact556, fact558, fact560, fact562, fact564, fact566, fact568, fact570, fact572, fact573, fact574, fact576, fact578, fact580, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises434 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  Core.mk_realises 3696640 (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact549) (dec_false fact551) (dec_false fact553) (dec_false fact554) (dec_false fact556) (dec_false fact558) (dec_false fact560) (dec_true fact562) (dec_false fact564) (dec_true fact566) (dec_true fact568) (dec_false fact570) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_true fact576) (dec_true fact578) (dec_true fact580) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow434 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact584, realises434⟩
-- 10000000000101100001110: sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness435 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact585, fact586, fact587, fact588, fact548, fact550, fact552, fact589, fact555, fact557, fact559, fact561, fact563, fact565, fact567, fact569, fact571, fact590, fact591, fact575, fact577, fact579, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises435 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  Core.mk_realises 3696641 (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact548) (dec_false fact550) (dec_false fact552) (dec_false fact589) (dec_false fact555) (dec_false fact557) (dec_false fact559) (dec_true fact561) (dec_false fact563) (dec_true fact565) (dec_true fact567) (dec_false fact569) (dec_false fact571) (dec_false fact590) (dec_false fact591) (dec_true fact575) (dec_true fact577) (dec_true fact579) (dec_false fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow435 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696641 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))), inferInstance, fact583, realises435⟩
-- 00000000100101100001110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness439 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) := ⟨fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact615, fact617, fact619, fact620, fact621, fact624, fact626, fact628, fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises439 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  Core.mk_realises 3696896 (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact601) (dec_true fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609) (dec_false fact611) (dec_true fact613) (dec_true fact615) (dec_false fact617) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact624) (dec_true fact626) (dec_true fact628) (dec_false fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow439 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3696896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact631, realises439⟩
-- 11001000000111100001110: sum(cofinite-naturals, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness448 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises448 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  Core.mk_realises 3700755 (dec_true fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_true fact644) (dec_true fact645) (dec_true fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow448 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700755 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact655, realises448⟩
-- 00000000100111100001110: sum(poset-two-zeros, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness449 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact676, fact677, fact678, fact679⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises449 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  Core.mk_realises 3700992 (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_false fact679)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow449 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3700992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact680, realises449⟩
-- 00000000100101110001110: sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness473 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises473 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  Core.mk_realises 3729664 (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_false fact693) (dec_true fact694) (dec_true fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_true fact701) (dec_true fact702) (dec_false fact703)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow473 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact704, realises473⟩
-- 00000000100111110001110: open-extension(sum(khalimsky-line, sum(nat-upper-alexandrov, two-chains-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness483 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))) := ⟨fact705, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises483 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  Core.mk_realises 3733760 (dec_false fact705) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_false fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow483 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))), inferInstance, fact730, realises483⟩
-- 00000000100111111001110: sum(nat-upper-alexandrov, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness493 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨Shared02.fact1547, fact337, fact339, fact341, Shared02.fact1541, Shared02.fact1549, Shared02.fact1546, Shared02.fact1526, Shared02.fact1544, Shared02.fact1529, Shared02.fact1531, Shared02.fact1540, Shared02.fact1535, Shared02.fact1543, Shared02.fact1537, Shared02.fact1533, fact731, fact356, fact732, fact675, Shared02.fact1542, Shared02.fact1545, Shared02.fact1530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises493 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  Core.mk_realises 3799296 (dec_false Shared02.fact1547) (dec_false fact337) (dec_false fact339) (dec_false fact341) (dec_false Shared02.fact1541) (dec_false Shared02.fact1549) (dec_false Shared02.fact1546) (dec_false Shared02.fact1526) (dec_true Shared02.fact1544) (dec_false Shared02.fact1529) (dec_false Shared02.fact1531) (dec_true Shared02.fact1540) (dec_true Shared02.fact1535) (dec_true Shared02.fact1543) (dec_true Shared02.fact1537) (dec_true Shared02.fact1533) (dec_true fact731) (dec_false fact356) (dec_false fact732) (dec_true fact675) (dec_true Shared02.fact1542) (dec_true Shared02.fact1545) (dec_false Shared02.fact1530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow493 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3799296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared02.fact1548, realises493⟩
-- 11001000000111000000001: sum(torus, product(cofinite-reals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness543 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises543 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  Core.mk_realises 4208659 (dec_true fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_true fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow543 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208659 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact756, realises543⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact781, realises553⟩
-- 10001110000101100000001: product(thomas-plank, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness558 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact782, fact785, fact786, fact787, fact789, fact792, fact794, fact796, fact798, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact814, fact815, fact816, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises558 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  Core.mk_realises 4221041 (dec_true fact782) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact789) (dec_true fact792) (dec_true fact794) (dec_false fact796) (dec_false fact798) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow558 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221041 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact818, realises558⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact819, fact820, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact819) (dec_true fact820) (dec_false fact822) (dec_false fact823) (dec_true fact824) (dec_true fact825) (dec_true fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact843, realises559⟩
-- 11001110000010010000001: sum(torus, opc-arens-fort)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness604 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(LocallyCompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) := ⟨fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises604 : Core.studyRow ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  Core.mk_realises 4231283 (dec_true fact844) (dec_true fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_true fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow604 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231283 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)), inferInstance, fact867, realises604⟩
-- 00000000000111010000001: sum(torus, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness622 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises622 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  Core.mk_realises 4241408 (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_false fact882) (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow622 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241408 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact891, realises622⟩
-- 10000000000111010000001: closed-extension(sum(torus, product(cofinite-reals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness623 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact892, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises623 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  Core.mk_realises 4241409 (dec_true fact892) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_true fact905) (dec_true fact906) (dec_true fact907) (dec_false fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_true fact916)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow623 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241409 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact917, realises623⟩
-- 00001000000111010000001: sum(torus, product(cofinite-reals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness624 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) := ⟨fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises624 : Core.studyRow ((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  Core.mk_realises 4241424 (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_true fact929) (dec_true fact930) (dec_true fact931) (dec_false fact932) (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow624 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241424 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact941, realises624⟩
-- 11001000000111010000001: sum(torus, cofinite-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness626 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (T1Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (CompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (CofiniteTopology ℝ)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (CofiniteTopology ℝ))) := ⟨fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises626 : Core.studyRow ((Circle × Circle) ⊕ (CofiniteTopology ℝ)) = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  Core.mk_realises 4241427 (dec_true fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_true fact953) (dec_true fact954) (dec_true fact955) (dec_false fact956) (dec_true fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_true fact964)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow626 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241427 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (CofiniteTopology ℝ)), inferInstance, fact965, realises626⟩
-- 00001110000111010000001: sum(torus, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness627 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises627 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  Core.mk_realises 4241520 (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_true fact971) (dec_true fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_true fact977) (dec_true fact978) (dec_true fact979) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow627 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241520 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact989, realises627⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1006, fact1008, fact1009, fact1011, fact1012, fact1013, fact1014, fact1015⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_true fact995) (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_true fact1001) (dec_false fact1002) (dec_true fact1003) (dec_true fact1004) (dec_true fact1006) (dec_false fact1008) (dec_false fact1009) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1016, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_true fact1022) (dec_true fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1040, realises653⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨fact3, fact2, fact790, fact1, fact788, fact791, fact793, fact795, fact797, fact800, fact799, fact18, fact22, fact17, fact27, fact1005, fact1007, fact26, fact1010, fact813, fact34, fact36, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true fact3) (dec_true fact2) (dec_true fact790) (dec_true fact1) (dec_true fact788) (dec_true fact791) (dec_true fact793) (dec_false fact795) (dec_false fact797) (dec_false fact800) (dec_false fact799) (dec_true fact18) (dec_false fact22) (dec_true fact17) (dec_true fact27) (dec_true fact1005) (dec_false fact1007) (dec_true fact26) (dec_false fact1010) (dec_false fact813) (dec_false fact34) (dec_false fact36) (dec_true fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, fact40, realises671⟩
-- 00000000000000000001001: closed-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness673 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises673 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  Core.mk_realises 4718592 (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_false fact1062) (dec_true fact1063)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow673 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1064, realises673⟩
-- 00001000000000000001001: closed-extension(product(two-limit-sequence, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness675 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises675 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  Core.mk_realises 4718608 (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow675 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact1088, realises675⟩
-- 00000000000010000001001: closed-extension(open-extension(sum(johnstone-dcpo, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness684 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1089, fact1091, fact1093, fact1097, fact1090, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1092, fact1108, fact1115, fact1116, fact1117, fact1113, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises684 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  Core.mk_realises 4722688 (dec_false fact1089) (dec_false fact1091) (dec_false fact1093) (dec_false fact1097) (dec_false fact1090) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1092) (dec_false fact1108) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1113) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow684 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.JohnstoneDcpoSpace) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1120, realises684⟩
-- 00001000000010000001001: closed-extension(open-extension(product(two-limit-sequence, johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness686 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1121, fact1122, fact1124, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1123, fact1140, fact1147, fact1148, fact1149, fact1145, fact1150, fact1151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises686 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  Core.mk_realises 4722704 (dec_false fact1121) (dec_false fact1122) (dec_false fact1124) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1123) (dec_false fact1140) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1145) (dec_false fact1150) (dec_true fact1151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow686 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1152, realises686⟩
-- 10000000000111000000101: sum(torus, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness769 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared03.fact1808, Shared03.fact1816, fact1153, fact1154, Shared03.fact1795, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, Shared03.fact1791, Shared03.fact1787, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, Shared03.fact1793, Shared03.fact1800, Shared03.fact1802, Shared03.fact1784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises769 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  Core.mk_realises 5257217 (dec_true Shared03.fact1808) (dec_false Shared03.fact1816) (dec_false fact1153) (dec_false fact1154) (dec_false Shared03.fact1795) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true Shared03.fact1791) (dec_true Shared03.fact1787) (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false Shared03.fact1793) (dec_true Shared03.fact1800) (dec_false Shared03.fact1802) (dec_true Shared03.fact1784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow769 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257217 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared03.fact1814, realises769⟩
-- 00000000100101100000101: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, discrete-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness787 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) := ⟨fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises787 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  Core.mk_realises 5269760 (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow787 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))), inferInstance, fact1190, realises787⟩
-- 00001110100101100000101: sum(two-chains-top-scott, product(poset-two-zeros, discrete-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness788 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) := ⟨fact278, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact286, Shared03.fact1697, fact289, fact248, fact250, fact293, fact253, fact296, Shared03.fact1688, fact299, fact1197, fact1198, fact303, Shared03.fact1692, Shared03.fact1700, fact1199⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises788 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  Core.mk_realises 5269872 (dec_false fact278) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact286) (dec_true Shared03.fact1697) (dec_false fact289) (dec_false fact248) (dec_true fact250) (dec_false fact293) (dec_true fact253) (dec_true fact296) (dec_false Shared03.fact1688) (dec_false fact299) (dec_false fact1197) (dec_false fact1198) (dec_false fact303) (dec_true Shared03.fact1692) (dec_false Shared03.fact1700) (dec_true fact1199)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow788 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269872 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))), inferInstance, Shared03.fact1704, realises788⟩
-- 00000000000111010000101: sum(torus, product(closed-ray-omega-one, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness837 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises837 : Core.studyRow ((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  Core.mk_realises 5289984 (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow837 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289984 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1223, realises837⟩
-- 10000000000111010000101: sum(torus, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness838 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (CompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises838 : Core.studyRow ((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  Core.mk_realises 5289985 (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_true fact1236) (dec_true fact1237) (dec_false fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow838 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5289985 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1247, realises838⟩
-- 00000000100101110000101: sum(discrete-reals, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness855 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises855 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  Core.mk_realises 5302528 (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_true fact1270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow855 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302528 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1271, realises855⟩
-- 00001110100101110000101: sum(discrete-reals, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness856 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact1367, Shared00.fact1370, Shared00.fact1360, Shared00.fact1372, fact1272, fact1273, fact1274, Shared00.fact1340, Shared01.fact1584, Shared00.fact1341, Shared00.fact1346, Shared00.fact1354, Shared00.fact1349, Shared00.fact1361, fact1275, fact1276, Shared00.fact1363, Shared00.fact1375, Shared00.fact1356, Shared00.fact1355, Shared01.fact1578, Shared01.fact1588, Shared01.fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises856 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  Core.mk_realises 5302640 (dec_false Shared00.fact1367) (dec_false Shared00.fact1370) (dec_false Shared00.fact1360) (dec_false Shared00.fact1372) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274) (dec_false Shared00.fact1340) (dec_true Shared01.fact1584) (dec_false Shared00.fact1341) (dec_false Shared00.fact1346) (dec_true Shared00.fact1354) (dec_false Shared00.fact1349) (dec_true Shared00.fact1361) (dec_true fact1275) (dec_true fact1276) (dec_false Shared00.fact1363) (dec_false Shared00.fact1375) (dec_false Shared00.fact1356) (dec_false Shared00.fact1355) (dec_true Shared01.fact1578) (dec_false Shared01.fact1588) (dec_true Shared01.fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow856 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302640 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared01.fact1595, realises856⟩
-- 00000000000111111000101: product(closed-ray-omega-one, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness877 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared00.fact1011, fact1279, fact1280, fact1281, Shared00.fact1005, Shared00.fact1013, Shared00.fact1010, Shared00.fact987, Shared00.fact1009, Shared00.fact990, Shared00.fact997, Shared00.fact1004, Shared00.fact1001, Shared00.fact1007, Shared00.fact1002, Shared00.fact999, Shared00.fact998, fact1282, fact1283, fact1284, Shared00.fact1006, fact1285, Shared00.fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises877 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  Core.mk_realises 5371904 (dec_false Shared00.fact1011) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false Shared00.fact1005) (dec_false Shared00.fact1013) (dec_false Shared00.fact1010) (dec_false Shared00.fact987) (dec_false Shared00.fact1009) (dec_false Shared00.fact990) (dec_false Shared00.fact997) (dec_true Shared00.fact1004) (dec_true Shared00.fact1001) (dec_true Shared00.fact1007) (dec_true Shared00.fact1002) (dec_true Shared00.fact999) (dec_true Shared00.fact998) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true Shared00.fact1006) (dec_false fact1285) (dec_true Shared00.fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow877 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371904 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared00.fact1012, realises877⟩
-- 10001000000111000000111: closed-extension(sum(torus, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness918 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1286, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises918 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  Core.mk_realises 7354385 (dec_true fact1286) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_true fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1298) (dec_true fact1299) (dec_true fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_true fact1307) (dec_true fact1308) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow918 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1310, realises918⟩
-- 10000000000111010000111: sum(torus, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness979 : (TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises979 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  Core.mk_realises 7387137 (dec_true fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_true fact1323) (dec_true fact1324) (dec_false fact1325) (dec_true fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_true fact1331) (dec_true fact1332) (dec_true fact1333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow979 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387137 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1334, realises979⟩
-- 00001000000111010000111: closed-extension(sum(torus, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness980 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1335, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises980 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  Core.mk_realises 7387152 (dec_false fact1335) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow980 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387152 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1359, realises980⟩
-- 10001000000111010000111: closed-extension(sum(torus, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness981 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1360, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises981 : Core.studyRow (TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  Core.mk_realises 7387153 (dec_true fact1360) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_true fact1372) (dec_true fact1373) (dec_true fact1374) (dec_false fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow981 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((Circle × Circle) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1384, realises981⟩
-- 00001110000111010000111: sum(torus, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness982 : (¬(TopologyByExample.TDSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises982 : Core.studyRow ((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  Core.mk_realises 7387248 (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_true fact1390) (dec_true fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_true fact1396) (dec_true fact1397) (dec_true fact1398) (dec_false fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow982 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7387248 : Nat).testBit i.val) :=
  ⟨((Circle × Circle) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1408, realises982⟩
-- 00000000000101100001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1028 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1409, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1028 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  Core.mk_realises 7890944 (dec_false fact1409) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_true fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1028 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1434, realises1028⟩
-- 10000000000101100001111: closed-extension(sum(khalimsky-line, product(two-limit-sequence, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1029 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1435, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1029 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  Core.mk_realises 7890945 (dec_true fact1435) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1029 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7890945 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1459, realises1029⟩
-- 00001110000101100001111: sum(khalimsky-line, product(two-limit-sequence, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1032 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1461, fact1462, fact1463, fact1464, fact1466, fact1468, fact1470, fact1472, fact1474, fact1476, fact1478, fact1480, fact1481, fact1483, fact1485, fact1487, fact1488, fact1489, fact1490, fact1492, fact1494, fact1496, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1032 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  Core.mk_realises 7891056 (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1466) (dec_true fact1468) (dec_true fact1470) (dec_false fact1472) (dec_false fact1474) (dec_false fact1476) (dec_false fact1478) (dec_true fact1480) (dec_false fact1481) (dec_true fact1483) (dec_true fact1485) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1492) (dec_true fact1494) (dec_true fact1496) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1032 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1500, realises1032⟩
-- 10001110000101100001111: sum(khalimsky-line, two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1033 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1033 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  Core.mk_realises 7891057 (dec_true fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_true fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1033 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891057 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1524, realises1033⟩
-- 00000000100101100001111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(khalimsky-line, non-coherent-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1035 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1035 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  Core.mk_realises 7891200 (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1035 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))), inferInstance, fact1548, realises1035⟩
-- 00001110100101100001111: sum(two-chains-top-scott, product(khalimsky-line, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1036 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact592, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact618, fact1555, fact1556, fact623, fact625, fact627, fact1557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1036 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  Core.mk_realises 7891312 (dec_false fact592) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554) (dec_false fact600) (dec_true fact602) (dec_false fact604) (dec_false fact606) (dec_true fact608) (dec_false fact610) (dec_true fact612) (dec_true fact614) (dec_false fact616) (dec_false fact618) (dec_false fact1555) (dec_false fact1556) (dec_true fact623) (dec_true fact625) (dec_true fact627) (dec_true fact1557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1036 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7891312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact630, realises1036⟩
-- 10001000000111100001111: closed-extension(sum(cofinite-naturals, two-limit-sequence))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1046 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence)))) := ⟨fact1558, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1046 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))) = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  Core.mk_realises 7895057 (dec_true fact1558) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1046 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895057 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.TwoLimitSequence))), inferInstance, fact1583, realises1046⟩
-- 00001110000111100001111: product(two-limit-sequence, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1047 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1460, fact1584, fact1585, fact1586, fact1465, fact1467, fact1469, fact1471, fact1473, fact1475, fact1477, fact1479, fact1587, fact1482, fact1484, fact1486, fact1588, fact1589, fact1590, fact1491, fact1493, fact1495, fact1497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1047 : Core.studyRow ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  Core.mk_realises 7895152 (dec_false fact1460) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1465) (dec_true fact1467) (dec_true fact1469) (dec_false fact1471) (dec_false fact1473) (dec_false fact1475) (dec_false fact1477) (dec_true fact1479) (dec_true fact1587) (dec_true fact1482) (dec_true fact1484) (dec_false fact1486) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1491) (dec_true fact1493) (dec_true fact1495) (dec_true fact1497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1047 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1499, realises1047⟩
-- 10001110000111100001111: open-extension(two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1048 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence))) := ⟨fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1048 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  Core.mk_realises 7895153 (dec_true fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_true fact1602) (dec_true fact1603) (dec_true fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1048 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895153 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.TwoLimitSequence)), inferInstance, fact1616, realises1048⟩
-- 11001110000111100001111: two-limit-sequence
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1049 : (TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence) ∧ (T1Space TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(T2Space TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence) ∧ (CompactSpace TopologyByExample.TwoLimitSequence) ∧ (LocallyCompactSpace TopologyByExample.TwoLimitSequence) ∧ (PrespectralSpace TopologyByExample.TwoLimitSequence) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence)) ∧ (¬(Finite TopologyByExample.TwoLimitSequence)) ∧ (Countable TopologyByExample.TwoLimitSequence) ∧ (FirstCountableTopology TopologyByExample.TwoLimitSequence) ∧ (SecondCountableTopology TopologyByExample.TwoLimitSequence) ∧ (BaireSpace TopologyByExample.TwoLimitSequence) := ⟨Shared03.fact1821, Shared03.fact1817, Shared03.fact1835, Shared03.fact1840, Shared03.fact1833, Shared03.fact1842, Shared03.fact1838, Shared03.fact1820, Shared03.fact1837, Shared03.fact1823, Shared03.fact1822, Shared03.fact1830, Shared03.fact1827, Shared03.fact1829, Shared03.fact1828, Shared03.fact1826, Shared03.fact1836, Shared03.fact1843, fact1610, Shared03.fact1832, Shared03.fact1834, Shared03.fact1831, Shared03.fact1825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1049 : Core.studyRow (TopologyByExample.TwoLimitSequence) = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  Core.mk_realises 7895155 (dec_true Shared03.fact1821) (dec_true Shared03.fact1817) (dec_false Shared03.fact1835) (dec_false Shared03.fact1840) (dec_true Shared03.fact1833) (dec_true Shared03.fact1842) (dec_true Shared03.fact1838) (dec_false Shared03.fact1820) (dec_false Shared03.fact1837) (dec_false Shared03.fact1823) (dec_false Shared03.fact1822) (dec_true Shared03.fact1830) (dec_true Shared03.fact1827) (dec_true Shared03.fact1829) (dec_true Shared03.fact1828) (dec_false Shared03.fact1826) (dec_false Shared03.fact1836) (dec_false Shared03.fact1843) (dec_false fact1610) (dec_true Shared03.fact1832) (dec_true Shared03.fact1834) (dec_true Shared03.fact1831) (dec_true Shared03.fact1825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1049 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895155 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoLimitSequence), inferInstance, Shared03.fact1839, realises1049⟩
-- 00000000100111100001111: sum(poset-two-zeros, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1050 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1637, fact1638, fact1639, fact1640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1050 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  Core.mk_realises 7895296 (dec_false fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1050 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895296 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1641, realises1050⟩
-- 00001110100111100001111: sum(poset-two-zeros, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1051 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, Shared03.fact772, fact1650, fact370, fact372, fact1651, fact375, fact1652, Shared03.fact751, fact1653, fact1654, fact1655, fact1656, Shared03.fact763, Shared03.fact776, fact1657⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1051 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  Core.mk_realises 7895408 (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_true fact1646) (dec_true fact1647) (dec_true fact1648) (dec_false fact1649) (dec_true Shared03.fact772) (dec_false fact1650) (dec_false fact370) (dec_true fact372) (dec_true fact1651) (dec_true fact375) (dec_true fact1652) (dec_false Shared03.fact751) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_true Shared03.fact763) (dec_true Shared03.fact776) (dec_true fact1657)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1051 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7895408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact785, realises1051⟩
-- 00000000100101110001111: sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1077 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1077 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  Core.mk_realises 7923968 (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_false fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1077 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1681, realises1077⟩
-- 00001110100101110001111: sum(khalimsky-line, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1078 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨Shared03.fact1378, Shared03.fact1384, Shared03.fact1369, Shared03.fact1389, fact1682, fact1683, fact1684, Shared03.fact1343, Shared03.fact1375, Shared03.fact1346, Shared03.fact1350, Shared03.fact1359, Shared03.fact1351, Shared03.fact1370, Shared03.fact1356, fact1685, Shared03.fact1371, Shared03.fact1390, Shared03.fact1361, fact1686, Shared03.fact1363, Shared03.fact1377, Shared03.fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1078 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  Core.mk_realises 7924080 (dec_false Shared03.fact1378) (dec_false Shared03.fact1384) (dec_false Shared03.fact1369) (dec_false Shared03.fact1389) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_false Shared03.fact1343) (dec_true Shared03.fact1375) (dec_false Shared03.fact1346) (dec_false Shared03.fact1350) (dec_true Shared03.fact1359) (dec_false Shared03.fact1351) (dec_true Shared03.fact1370) (dec_true Shared03.fact1356) (dec_true fact1685) (dec_false Shared03.fact1371) (dec_false Shared03.fact1390) (dec_false Shared03.fact1361) (dec_true fact1686) (dec_true Shared03.fact1363) (dec_true Shared03.fact1377) (dec_true Shared03.fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1078 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7924080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, Shared03.fact1379, realises1078⟩
-- 00000000100111110001111: open-extension(sum(khalimsky-line, sum(two-chains-top-scott, nat-two-tops-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1091 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) := ⟨fact1687, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1091 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  Core.mk_realises 7928064 (dec_false fact1687) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1091 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))), inferInstance, fact1711, realises1091⟩
-- 00001110100111110001111: open-extension(sum(khalimsky-line, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1092 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1712, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1092 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  Core.mk_realises 7928176 (dec_false fact1712) (dec_false fact1714) (dec_false fact1715) (dec_false fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_false fact1720) (dec_true fact1721) (dec_false fact1722) (dec_false fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_true fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1092 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7928176 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1736, realises1092⟩
-- 00000000100111111001111: sum(two-chains-top-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1104 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨Shared01.fact1653, Shared01.fact1656, Shared01.fact1646, Shared01.fact1658, Shared02.fact1660, Shared02.fact1671, Shared02.fact1667, Shared01.fact1619, Shared02.fact1664, Shared01.fact1622, Shared01.fact1624, Shared01.fact1640, Shared01.fact1632, Shared01.fact1647, Shared01.fact1635, Shared02.fact1658, fact1737, Shared01.fact1662, Shared01.fact1643, fact1636, Shared02.fact1662, Shared01.fact1651, Shared02.fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1104 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  Core.mk_realises 7993600 (dec_false Shared01.fact1653) (dec_false Shared01.fact1656) (dec_false Shared01.fact1646) (dec_false Shared01.fact1658) (dec_false Shared02.fact1660) (dec_false Shared02.fact1671) (dec_false Shared02.fact1667) (dec_false Shared01.fact1619) (dec_true Shared02.fact1664) (dec_false Shared01.fact1622) (dec_false Shared01.fact1624) (dec_true Shared01.fact1640) (dec_true Shared01.fact1632) (dec_true Shared01.fact1647) (dec_true Shared01.fact1635) (dec_true Shared02.fact1658) (dec_true fact1737) (dec_false Shared01.fact1662) (dec_false Shared01.fact1643) (dec_true fact1636) (dec_true Shared02.fact1662) (dec_true Shared01.fact1651) (dec_true Shared02.fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, Shared02.fact1669, realises1104⟩
-- 00001110100111111001111: two-chains-top-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1105 : (¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T1Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(T2Space TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (CompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (PrespectralSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace)) ∧ (¬(Finite TopologyByExample.TwoChainsTopScottSpace)) ∧ (Countable TopologyByExample.TwoChainsTopScottSpace) ∧ (FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace) ∧ (BaireSpace TopologyByExample.TwoChainsTopScottSpace) := ⟨Shared03.fact1341, Shared00.fact1369, Shared00.fact1359, Shared00.fact1371, Shared00.fact1784, Shared00.fact995, Shared00.fact994, Shared03.fact1342, Shared03.fact771, Shared03.fact1345, Shared03.fact1344, Shared03.fact1358, Shared02.fact1534, Shared03.fact1357, Shared03.fact1355, Shared03.fact1717, Shared03.fact1354, Shared00.fact1374, Shared00.fact1358, fact622, Shared03.fact762, Shared03.fact761, Shared03.fact1348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1105 : Core.studyRow (TopologyByExample.TwoChainsTopScottSpace) = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  Core.mk_realises 7993712 (dec_false Shared03.fact1341) (dec_false Shared00.fact1369) (dec_false Shared00.fact1359) (dec_false Shared00.fact1371) (dec_true Shared00.fact1784) (dec_true Shared00.fact995) (dec_true Shared00.fact994) (dec_false Shared03.fact1342) (dec_true Shared03.fact771) (dec_false Shared03.fact1345) (dec_false Shared03.fact1344) (dec_true Shared03.fact1358) (dec_true Shared02.fact1534) (dec_true Shared03.fact1357) (dec_true Shared03.fact1355) (dec_true Shared03.fact1717) (dec_true Shared03.fact1354) (dec_false Shared00.fact1374) (dec_false Shared00.fact1358) (dec_true fact622) (dec_true Shared03.fact762) (dec_true Shared03.fact761) (dec_true Shared03.fact1348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.TwoChainsTopScottSpace), inferInstance, Shared03.fact784, realises1105⟩
-- 11001000000111100001001: sum(alexandroff-duplicate(almost-disjoint-noetherian-nat), two-limit-sequence)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1230 : (TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (CompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (Countable ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) ∧ (¬(FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)))) ∧ (BaireSpace ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence))) := ⟨fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1230 : Core.studyRow ((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)) = (fun i ↦ (4749331 : Nat).testBit i.val) :=
  Core.mk_realises 4749331 (dec_true fact1738) (dec_true fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_false fact1743) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_true fact1749) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_true fact1761)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4749331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) ⊕ (TopologyByExample.TwoLimitSequence)), inferInstance, fact1762, realises1230⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
