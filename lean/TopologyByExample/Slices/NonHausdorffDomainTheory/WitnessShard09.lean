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
private noncomputable abbrev sp4 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private noncomputable abbrev sp6 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp8 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp9 := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp13 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp14 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp15 := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp16 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp18 := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp21 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp22 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp24 := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp25 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp26 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))
private noncomputable abbrev sp27 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp29 := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := (TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp34 := (TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp35 := (WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp38 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp40 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp42 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp43 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp46 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp47 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp48 := (WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))
private noncomputable abbrev sp49 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp50 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))
private noncomputable abbrev sp51 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp52 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp53 := (TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp54 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp55 := (TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp56 := (TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp58 := (TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp59 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp61 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp65 := (CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)
private noncomputable abbrev sp66 := (TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)
private noncomputable abbrev sp67 := (WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)
private noncomputable abbrev sp68 := (TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp69 := TopologyByExample.ClosedExtension TopologyByExample.OmegaOne
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1097 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact1 : ¬(T1Space (sp8)) :=
  propLogic12 _ _ _ Shared02.fact834 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic12 _ _ _ Shared02.fact829 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact3 : ¬(T2Space (sp8)) :=
  propLogic12 _ _ _ Shared02.fact835 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1094 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1095 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1069 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h21 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h22 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h21
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h22
  have h20 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h21
    let h_nonempty := h22
    exact (inferInstance))
  exact h20
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition9 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h24 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h24
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h23 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h25 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic24 _ _ _ _ _ Shared03.fact545 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic15 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1072 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact14 : TopologyByExample.CSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact527 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact15 : TopologyByExample.CSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact1013 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact16 : TopologyByExample.CSpace (sp8) :=
  propLogic19 _ _ _ Shared03.fact1083 fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact17 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ Shared02.fact402 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact18 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact19 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact538 fact18 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact20 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact187 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact21 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic19 _ _ _ Shared03.fact1085 fact20 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact22 : ¬(CompactSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact23 : LocallyCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact537 fact17 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact24 : LocallyCompactSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact186 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact25 : LocallyCompactSpace (sp8) :=
  propLogic19 _ _ _ Shared03.fact1084 fact24 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact26 : ¬(PrespectralSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1071 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact27 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic12 _ _ _ Shared03.fact173 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact28 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic15 _ _ _ fact27 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic12 _ _ _ Shared02.fact830 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact30 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic12 _ _ _ Shared02.fact836 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact31 : ¬(Finite (sp8)) :=
  propLogic12 _ _ _ Shared02.fact826 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact32 : ¬(Countable (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1068 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact33 : ¬(FirstCountableTopology (sp54)) :=
  have _h72 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  propLogic22 _ _ Shared02.fact399 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact34 : ¬(FirstCountableTopology (sp32)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact35 : ¬(FirstCountableTopology (sp8)) :=
  propLogic15 _ _ _ fact34 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact36 : ¬(SecondCountableTopology (sp54)) :=
  have _h79 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic22 _ _ Shared03.fact558 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact37 : ¬(SecondCountableTopology (sp32)) :=
  propLogic15 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact38 : ¬(SecondCountableTopology (sp8)) :=
  propLogic15 _ _ _ fact37 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact39 : ¬(BaireSpace (sp8)) :=
  propLogic12 _ _ _ Shared03.fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
private theorem fact40 : T0Space (sp54) :=
  propLogic18 _ _ _ Shared03.fact552 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact41 : T0Space (sp32) :=
  propLogic19 _ _ _ Shared03.fact239 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact42 : T0Space (sp8) :=
  propLogic19 _ _ _ Shared03.fact1066 fact41 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition43 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h93 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h93
private theorem fact44 : ¬(TopologyByExample.TDSpace (sp63)) :=
  have _h94 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h95 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact412 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact45 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic15 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact46 : ¬(T1Space (sp63)) :=
  have _h100 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h101 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact414 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact47 : ¬(T1Space (sp40)) :=
  propLogic15 _ _ _ fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact48 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h106 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h107 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic62 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact49 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic15 _ _ _ fact48 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact50 : ¬(T2Space (sp63)) :=
  have _h112 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h113 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact415 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact51 : ¬(T2Space (sp40)) :=
  propLogic15 _ _ _ fact50 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact52 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1094 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1095 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h124 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h125 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact56 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic15 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact57 : TopologyByExample.CSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact1013 Shared02.fact402 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact58 : TopologyByExample.DSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact1015 Shared02.fact406 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact59 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic35 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp63)))
private theorem fact60 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact1092 fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1072 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact62 : TopologyByExample.CSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact1083 fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact63 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact187 fact18 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact64 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact1085 fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact65 : ¬(CompactSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact66 : LocallyCompactSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact186 fact17 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact67 : LocallyCompactSpace (sp40) :=
  propLogic19 _ _ _ Shared03.fact1084 fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact68 : ¬(PrespectralSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1071 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact69 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h154 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h155 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic61 _ _ _ _ _ Shared03.fact173 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact70 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic15 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h160 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h161 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic58 _ _ _ Shared03.fact219 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic15 _ _ _ fact71 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact73 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h166 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h167 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact418 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact74 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic15 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact75 : ¬(Finite (sp63)) :=
  have _h172 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h173 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact407 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact76 : ¬(Finite (sp40)) :=
  propLogic15 _ _ _ fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact77 : ¬(Countable (sp63)) :=
  have _h178 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h179 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic59 _ _ _ Shared02.fact405 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact78 : ¬(Countable (sp40)) :=
  propLogic15 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact79 : ¬(FirstCountableTopology (sp63)) :=
  have _h184 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  propLogic22 _ _ Shared02.fact399 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact80 : ¬(FirstCountableTopology (sp40)) :=
  propLogic15 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact81 : ¬(SecondCountableTopology (sp63)) :=
  have _h189 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  propLogic22 _ _ Shared02.fact410 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact82 : ¬(SecondCountableTopology (sp40)) :=
  propLogic15 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact83 : ¬(BaireSpace (sp40)) :=
  propLogic12 _ _ _ Shared03.fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact84 : T0Space (sp63) :=
  propLogic38 _ _ _ Shared03.fact239 Shared02.fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact85 : T0Space (sp40) :=
  propLogic19 _ _ _ Shared03.fact1066 fact84 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp63)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic16 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty TopologyByExample.RealScottSpace := by
  have h202 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition88 : Nonempty (sp8) := by
  have h203 : Nonempty TopologyByExample.RealScottSpace := condition87
  let : Nonempty TopologyByExample.RealScottSpace := h203
  have h201 : Nonempty (sp8) := inferInstance
  exact h201
private theorem fact89 : ¬(T1Space (sp1)) :=
  have _h204 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp8)))
private theorem fact90 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h207 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp8)))
private theorem fact91 : ¬(T2Space (sp1)) :=
  have _h210 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp8)))
private theorem fact92 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic16 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp8)))
private theorem fact93 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic16 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp8)))
private theorem fact94 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic16 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp8)))
private theorem fact95 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp8)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic16 _ _ fact12 («conditional_rule.open-extension-scott» (X := (sp8)))
private theorem fact97 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic16 _ _ fact13 («conditional_rule.open-extension-b-space» (X := (sp8)))
private theorem fact98 : TopologyByExample.CSpace (sp1) :=
  propLogic20 _ _ fact16 («conditional_rule.open-extension-c-space» (X := (sp8)))
private theorem fact99 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact21 («conditional_rule.open-extension-core-compact» (X := (sp8)))
private theorem fact100 : CompactSpace (sp1) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp8)))
private theorem fact101 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ fact25 («conditional_rule.open-extension-locally-compact» (X := (sp8)))
private theorem fact102 : ¬(PrespectralSpace (sp1)) :=
  propLogic16 _ _ fact26 («conditional_rule.open-extension-compact-open-basis» (X := (sp8)))
private theorem fact103 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic16 _ _ fact28 («conditional_rule.open-extension-coherent» (X := (sp8)))
private theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ fact29 («conditional_rule.open-extension-noetherian» (X := (sp8)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h239 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact106 : ¬(Finite (sp1)) :=
  propLogic16 _ _ fact31 («conditional_rule.open-extension-finite» (X := (sp8)))
private theorem fact107 : ¬(Countable (sp1)) :=
  propLogic16 _ _ fact32 («conditional_rule.open-extension-countable» (X := (sp8)))
private theorem fact108 : ¬(FirstCountableTopology (sp1)) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-first-countable» (X := (sp8)))
private theorem fact109 : ¬(SecondCountableTopology (sp1)) :=
  propLogic16 _ _ fact38 («conditional_rule.open-extension-second-countable» (X := (sp8)))
private theorem fact110 : ¬(BaireSpace (sp1)) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-baire» (X := (sp8)))
private theorem fact111 : T0Space (sp1) :=
  propLogic20 _ _ fact42 («conditional_rule.open-extension-t0» (X := (sp8)))
private theorem fact112 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic16 _ _ fact45 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition113 : Nonempty (sp40) := by
  have h257 : Nonempty TopologyByExample.RealScottSpace := condition87
  let : Nonempty TopologyByExample.RealScottSpace := h257
  have h256 : Nonempty (sp40) := inferInstance
  exact h256
private theorem fact114 : ¬(T1Space (sp23)) :=
  have _h258 : Nonempty (sp40) := condition113
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact115 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h261 : Nonempty (sp40) := condition113
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact116 : ¬(T2Space (sp23)) :=
  have _h264 : Nonempty (sp40) := condition113
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact117 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic16 _ _ fact52 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact118 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic16 _ _ fact53 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic16 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic16 _ _ fact56 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact121 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic20 _ _ fact60 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact122 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ fact61 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact123 : TopologyByExample.CSpace (sp23) :=
  propLogic20 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact124 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic20 _ _ fact64 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact125 : CompactSpace (sp23) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact126 : LocallyCompactSpace (sp23) :=
  propLogic20 _ _ fact67 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact127 : ¬(PrespectralSpace (sp23)) :=
  propLogic16 _ _ fact68 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact128 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic16 _ _ fact70 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact129 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic16 _ _ fact72 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact130 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h293 : Nonempty (sp40) := condition113
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact131 : ¬(Finite (sp23)) :=
  propLogic16 _ _ fact76 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact132 : ¬(Countable (sp23)) :=
  propLogic16 _ _ fact78 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact133 : ¬(FirstCountableTopology (sp23)) :=
  propLogic16 _ _ fact80 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact134 : ¬(SecondCountableTopology (sp23)) :=
  propLogic16 _ _ fact82 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact135 : ¬(BaireSpace (sp23)) :=
  propLogic16 _ _ fact83 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact136 : T0Space (sp23) :=
  propLogic20 _ _ fact85 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact137 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact138 : ¬(T1Space (sp24)) :=
  propLogic59 _ _ _ Shared03.fact710 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact139 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact140 : ¬(T2Space (sp24)) :=
  propLogic59 _ _ _ Shared03.fact712 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact141 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact691 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact142 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact143 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact704 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact144 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic59 _ _ _ Shared03.fact671 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact145 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact699 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact146 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact674 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact147 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact677 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact148 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic63 _ _ _ Shared00.fact621 Shared03.fact688 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact149 : ¬(CompactSpace (sp24)) :=
  propLogic58 _ _ _ Shared00.fact618 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact150 : LocallyCompactSpace (sp24) :=
  propLogic63 _ _ _ Shared00.fact625 Shared03.fact697 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact151 : PrespectralSpace (sp24) :=
  propLogic63 _ _ _ Shared00.fact619 Shared03.fact685 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact152 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic58 _ _ _ Shared00.fact617 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact153 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic58 _ _ _ Shared00.fact627 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact154 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact716 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact155 : ¬(Finite (sp24)) :=
  propLogic59 _ _ _ Shared03.fact693 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact156 : ¬(Countable (sp24)) :=
  propLogic59 _ _ _ Shared03.fact690 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact157 : ¬(FirstCountableTopology (sp24)) :=
  propLogic59 _ _ _ Shared03.fact694 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact158 : ¬(SecondCountableTopology (sp24)) :=
  propLogic59 _ _ _ Shared03.fact701 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact159 : ¬(BaireSpace (sp24)) :=
  propLogic59 _ _ _ Shared03.fact676 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact160 : T0Space (sp24) :=
  propLogic63 _ _ _ Shared00.fact629 Shared03.fact708 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact161 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact716 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : ¬(T1Space (sp29)) :=
  propLogic14 _ _ _ Shared02.fact719 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact710 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : ¬(T2Space (sp29)) :=
  propLogic14 _ _ _ Shared02.fact721 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : TopologyByExample.DSpace (sp29) :=
  propLogic64 _ _ _ Shared02.fact703 Shared00.fact624 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact722 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact715 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic14 _ _ _ Shared02.fact691 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact712 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact692 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact694 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic64 _ _ _ Shared02.fact699 Shared00.fact621 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(CompactSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact618 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : LocallyCompactSpace (sp29) :=
  propLogic64 _ _ _ Shared02.fact711 Shared00.fact625 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : PrespectralSpace (sp29) :=
  propLogic64 _ _ _ Shared02.fact698 Shared00.fact619 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact617 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic21 _ _ _ Shared00.fact627 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact725 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(Finite (sp29)) :=
  propLogic14 _ _ _ Shared02.fact707 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(Countable (sp29)) :=
  propLogic14 _ _ _ Shared02.fact701 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(FirstCountableTopology (sp29)) :=
  propLogic14 _ _ _ Shared02.fact708 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(SecondCountableTopology (sp29)) :=
  propLogic14 _ _ _ Shared02.fact714 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(BaireSpace (sp29)) :=
  propLogic14 _ _ _ Shared02.fact693 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : T0Space (sp29) :=
  propLogic64 _ _ _ Shared02.fact717 Shared00.fact629 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) (Y := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic58 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact186 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic15 _ _ _ fact185 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact187 : ¬(T1Space (sp9)) :=
  propLogic59 _ _ _ Shared00.fact491 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact188 : ¬(T1Space (sp3)) :=
  propLogic15 _ _ _ fact187 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact189 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact483 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic15 _ _ _ fact189 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact191 : ¬(T2Space (sp9)) :=
  propLogic59 _ _ _ Shared00.fact492 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact192 : ¬(T2Space (sp3)) :=
  propLogic15 _ _ _ fact191 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact193 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact479 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact194 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic15 _ _ _ fact193 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact493 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact196 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic15 _ _ _ fact195 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact197 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact487 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic15 _ _ _ fact197 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact199 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic58 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact200 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic15 _ _ _ fact199 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact485 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact202 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic15 _ _ _ fact201 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact203 : TopologyByExample.BSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact990 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact204 : TopologyByExample.BSpace (sp9) :=
  propLogic63 _ _ _ fact203 Shared00.fact465 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact205 : TopologyByExample.BSpace (sp3) :=
  propLogic19 _ _ _ Shared03.fact270 fact204 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact206 : TopologyByExample.CSpace (sp9) :=
  propLogic63 _ _ _ fact57 Shared00.fact470 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact207 : TopologyByExample.CSpace (sp3) :=
  propLogic19 _ _ _ Shared03.fact273 fact206 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact208 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic63 _ _ _ fact63 Shared00.fact477 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact209 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic19 _ _ _ Shared03.fact284 fact208 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact210 : ¬(CompactSpace (sp3)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact211 : LocallyCompactSpace (sp9) :=
  propLogic63 _ _ _ fact66 Shared00.fact484 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact212 : LocallyCompactSpace (sp3) :=
  propLogic19 _ _ _ Shared03.fact283 fact211 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact213 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ Shared02.fact401 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact214 : PrespectralSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact991 fact213 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact215 : PrespectralSpace (sp9) :=
  propLogic63 _ _ _ fact214 Shared00.fact476 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : PrespectralSpace (sp3) :=
  propLogic19 _ _ _ Shared03.fact280 fact215 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact217 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic58 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact218 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic15 _ _ _ fact217 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact219 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact220 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact494 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic15 _ _ _ fact220 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact222 : ¬(Finite (sp3)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact223 : ¬(Countable (sp3)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact224 : ¬(FirstCountableTopology (sp9)) :=
  propLogic58 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(FirstCountableTopology (sp3)) :=
  propLogic15 _ _ _ fact224 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact226 : ¬(SecondCountableTopology (sp3)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact227 : ¬(BaireSpace (sp9)) :=
  propLogic59 _ _ _ Shared00.fact468 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : ¬(BaireSpace (sp3)) :=
  propLogic15 _ _ _ fact227 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact229 : T0Space (sp9) :=
  propLogic63 _ _ _ fact84 Shared00.fact490 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : T0Space (sp3) :=
  propLogic19 _ _ _ Shared03.fact294 fact229 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp9)))
private theorem fact231 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic59 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact232 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic15 _ _ _ fact231 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact233 : ¬(T1Space (sp41)) :=
  propLogic58 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact234 : ¬(T1Space (sp26)) :=
  propLogic15 _ _ _ fact233 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact235 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact236 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic15 _ _ _ fact235 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact237 : ¬(T2Space (sp41)) :=
  propLogic58 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact238 : ¬(T2Space (sp26)) :=
  propLogic15 _ _ _ fact237 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact239 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact201 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact240 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic15 _ _ _ fact239 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact242 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic15 _ _ _ fact241 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact243 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ _ fact243 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic59 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact246 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic15 _ _ _ fact245 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact247 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1051 fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact248 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact291 fact247 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact249 : TopologyByExample.BSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1033 fact203 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact250 : TopologyByExample.BSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact270 fact249 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact251 : TopologyByExample.CSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact1037 fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact252 : TopologyByExample.CSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact273 fact251 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact253 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact191 fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact254 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact284 fact253 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact255 : ¬(CompactSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact256 : LocallyCompactSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact190 fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact257 : LocallyCompactSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact283 fact256 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact258 : PrespectralSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact683 fact214 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact259 : PrespectralSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact280 fact258 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact260 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic59 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact261 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic15 _ _ _ fact260 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact264 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic15 _ _ _ fact263 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact265 : ¬(Finite (sp26)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact266 : ¬(Countable (sp26)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact267 : ¬(FirstCountableTopology (sp41)) :=
  propLogic59 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact268 : ¬(FirstCountableTopology (sp26)) :=
  propLogic15 _ _ _ fact267 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact269 : ¬(SecondCountableTopology (sp26)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact270 : ¬(BaireSpace (sp41)) :=
  propLogic58 _ _ _ Shared03.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact271 : ¬(BaireSpace (sp26)) :=
  propLogic15 _ _ _ fact270 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact272 : T0Space (sp41) :=
  propLogic63 _ _ _ Shared03.fact241 fact84 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact273 : T0Space (sp26) :=
  propLogic19 _ _ _ Shared03.fact294 fact272 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp41)))
private theorem fact274 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic0 _ _ Shared02.fact403 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact275 : CompactSpace (sp63) :=
  propLogic38 _ _ _ Shared03.fact178 fact274 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact276 : CompactSpace (sp9) :=
  propLogic63 _ _ _ fact275 Shared00.fact474 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic58 _ _ _ fact71 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(Finite (sp9)) :=
  propLogic59 _ _ _ Shared00.fact480 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(Countable (sp9)) :=
  propLogic59 _ _ _ Shared00.fact478 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(SecondCountableTopology (sp9)) :=
  propLogic59 _ _ _ Shared00.fact486 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : CompactSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact181 fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact282 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic59 _ _ _ fact71 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact283 : ¬(Finite (sp41)) :=
  propLogic58 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact284 : ¬(Countable (sp41)) :=
  propLogic59 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact285 : ¬(SecondCountableTopology (sp41)) :=
  propLogic59 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact286 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h607 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h608 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic21 _ _ _ Shared02.fact412 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact287 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact288 : ¬(T1Space (sp54)) :=
  have _h613 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h614 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact564 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact289 : ¬(T1Space (sp30)) :=
  propLogic15 _ _ _ fact288 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h619 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h620 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic50 _ _ _ Shared03.fact554 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic15 _ _ _ fact290 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact292 : ¬(T2Space (sp54)) :=
  have _h625 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h626 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact566 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact293 : ¬(T2Space (sp30)) :=
  propLogic15 _ _ _ fact292 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact294 : ¬(TopologyByExample.DSpace (sp54)) :=
  have _h631 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h632 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact543 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact295 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic15 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact296 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  have _h637 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h638 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic24 _ _ _ _ _ Shared03.fact553 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact297 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic15 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact298 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  have _h643 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h644 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact560 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact299 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic15 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact300 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h649 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h650 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic21 _ _ _ Shared02.fact400 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1072 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact304 : TopologyByExample.CSpace (sp30) :=
  propLogic19 _ _ _ Shared03.fact1083 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic19 _ _ _ Shared03.fact1085 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact306 : ¬(CompactSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact307 : LocallyCompactSpace (sp30) :=
  propLogic19 _ _ _ Shared03.fact1084 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact308 : ¬(PrespectralSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1071 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact309 : TopologicalSpace.NoetherianSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact529 Shared02.fact403 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact310 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic0 _ _ fact309 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp54)))
private theorem fact311 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic19 _ _ _ Shared03.fact1077 fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic12 _ _ _ Shared02.fact830 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h677 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h678 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact574 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact314 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic15 _ _ _ fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact315 : ¬(Finite (sp54)) :=
  have _h683 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h684 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact546 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact316 : ¬(Finite (sp30)) :=
  propLogic15 _ _ _ fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact317 : ¬(Countable (sp54)) :=
  have _h689 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h690 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic14 _ _ _ Shared03.fact541 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact318 : ¬(Countable (sp30)) :=
  propLogic15 _ _ _ fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact319 : ¬(FirstCountableTopology (sp30)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact320 : ¬(SecondCountableTopology (sp30)) :=
  propLogic15 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact321 : ¬(BaireSpace (sp30)) :=
  propLogic12 _ _ _ Shared03.fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact322 : T0Space (sp30) :=
  propLogic19 _ _ _ Shared03.fact1066 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp54)))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic59 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact324 : ¬(T1Space (sp61)) :=
  propLogic59 _ _ _ Shared02.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic59 _ _ _ Shared02.fact408 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact326 : ¬(T2Space (sp61)) :=
  propLogic59 _ _ _ Shared02.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact327 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1087 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact328 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1094 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact329 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1095 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact330 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact331 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic63 _ _ _ Shared03.fact1092 Shared02.fact409 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact332 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1072 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact333 : TopologyByExample.CSpace (sp61) :=
  propLogic63 _ _ _ Shared03.fact1083 Shared02.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact334 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic63 _ _ _ Shared03.fact1085 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact335 : ¬(CompactSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1080 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact336 : LocallyCompactSpace (sp61) :=
  propLogic63 _ _ _ Shared03.fact1084 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact337 : ¬(PrespectralSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1071 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact338 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic63 _ _ _ Shared03.fact1077 Shared02.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact339 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic58 _ _ _ Shared02.fact830 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact340 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic59 _ _ _ Shared02.fact418 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact341 : ¬(Finite (sp61)) :=
  propLogic59 _ _ _ Shared02.fact407 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact342 : ¬(Countable (sp61)) :=
  propLogic59 _ _ _ Shared02.fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact343 : ¬(FirstCountableTopology (sp61)) :=
  propLogic59 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact344 : ¬(SecondCountableTopology (sp61)) :=
  propLogic59 _ _ _ Shared02.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact345 : ¬(BaireSpace (sp61)) :=
  propLogic58 _ _ _ Shared03.fact1074 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact346 : T0Space (sp61) :=
  propLogic63 _ _ _ Shared03.fact1066 Shared02.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic16 _ _ fact287 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition348 : Nonempty (sp30) := by
  have h753 : Nonempty TopologyByExample.RealScottSpace := condition87
  let : Nonempty TopologyByExample.RealScottSpace := h753
  have h752 : Nonempty (sp30) := inferInstance
  exact h752
private theorem fact349 : ¬(T1Space (sp12)) :=
  have _h754 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h757 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact351 : ¬(T2Space (sp12)) :=
  have _h760 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact352 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic16 _ _ fact295 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic16 _ _ fact297 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic16 _ _ fact299 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact301 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic16 _ _ fact302 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic16 _ _ fact303 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact358 : TopologyByExample.CSpace (sp12) :=
  propLogic20 _ _ fact304 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic20 _ _ fact305 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact360 : CompactSpace (sp12) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact361 : LocallyCompactSpace (sp12) :=
  propLogic20 _ _ fact307 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact362 : ¬(PrespectralSpace (sp12)) :=
  propLogic16 _ _ fact308 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact363 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic20 _ _ fact311 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic16 _ _ fact312 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h789 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact366 : ¬(Finite (sp12)) :=
  propLogic16 _ _ fact316 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact367 : ¬(Countable (sp12)) :=
  propLogic16 _ _ fact318 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact368 : ¬(FirstCountableTopology (sp12)) :=
  propLogic16 _ _ fact319 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact369 : ¬(SecondCountableTopology (sp12)) :=
  propLogic16 _ _ fact320 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact370 : ¬(BaireSpace (sp12)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact371 : T0Space (sp12) :=
  propLogic20 _ _ fact322 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic16 _ _ fact323 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition373 : Nonempty (sp61) := by
  have h807 : Nonempty TopologyByExample.RealScottSpace := condition87
  let : Nonempty TopologyByExample.RealScottSpace := h807
  have h806 : Nonempty (sp61) := inferInstance
  exact h806
private theorem fact374 : ¬(T1Space (sp44)) :=
  have _h808 : Nonempty (sp61) := condition373
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h811 : Nonempty (sp61) := condition373
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact376 : ¬(T2Space (sp44)) :=
  have _h814 : Nonempty (sp61) := condition373
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic16 _ _ fact327 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic16 _ _ fact328 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact379 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic16 _ _ fact329 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic16 _ _ fact330 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact381 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic20 _ _ fact331 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic16 _ _ fact332 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact383 : TopologyByExample.CSpace (sp44) :=
  propLogic20 _ _ fact333 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact384 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic20 _ _ fact334 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact385 : CompactSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact386 : LocallyCompactSpace (sp44) :=
  propLogic20 _ _ fact336 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact387 : ¬(PrespectralSpace (sp44)) :=
  propLogic16 _ _ fact337 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact388 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic20 _ _ fact338 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic16 _ _ fact339 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h843 : Nonempty (sp61) := condition373
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact391 : ¬(Finite (sp44)) :=
  propLogic16 _ _ fact341 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact392 : ¬(Countable (sp44)) :=
  propLogic16 _ _ fact342 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact393 : ¬(FirstCountableTopology (sp44)) :=
  propLogic16 _ _ fact343 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact394 : ¬(SecondCountableTopology (sp44)) :=
  propLogic16 _ _ fact344 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact395 : ¬(BaireSpace (sp44)) :=
  propLogic16 _ _ fact345 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact396 : T0Space (sp44) :=
  propLogic20 _ _ fact346 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact397 : ¬(TopologyByExample.TDSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact398 : ¬(T1Space (sp52)) :=
  propLogic15 _ _ _ Shared03.fact710 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact696 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact400 : ¬(T2Space (sp52)) :=
  propLogic15 _ _ _ Shared03.fact712 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact401 : ¬(TopologyByExample.DSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact691 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact402 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact403 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact704 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact404 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic12 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact405 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic12 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact406 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic12 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact407 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic12 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact408 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic19 _ _ _ Shared00.fact342 Shared03.fact688 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact409 : ¬(CompactSpace (sp52)) :=
  propLogic12 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact410 : LocallyCompactSpace (sp52) :=
  propLogic19 _ _ _ Shared00.fact340 Shared03.fact697 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact411 : PrespectralSpace (sp52) :=
  propLogic19 _ _ _ Shared00.fact341 Shared03.fact685 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact412 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic19 _ _ _ Shared00.fact334 Shared03.fact680 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact413 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic12 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact414 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact716 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact415 : ¬(Finite (sp52)) :=
  propLogic12 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact416 : ¬(Countable (sp52)) :=
  propLogic12 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact417 : ¬(FirstCountableTopology (sp52)) :=
  propLogic15 _ _ _ Shared03.fact694 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact418 : ¬(SecondCountableTopology (sp52)) :=
  propLogic12 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact419 : ¬(BaireSpace (sp52)) :=
  propLogic15 _ _ _ Shared03.fact676 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact420 : T0Space (sp52) :=
  propLogic19 _ _ _ Shared00.fact353 Shared03.fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
private theorem fact421 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact716 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact422 : ¬(T1Space (sp55)) :=
  propLogic15 _ _ _ Shared02.fact719 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact423 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact710 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact424 : ¬(T2Space (sp55)) :=
  propLogic15 _ _ _ Shared02.fact721 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact425 : TopologyByExample.DSpace (sp55) :=
  propLogic19 _ _ _ Shared00.fact346 Shared02.fact703 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact426 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact427 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact715 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact428 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic12 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact430 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact431 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact432 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic19 _ _ _ Shared00.fact342 Shared02.fact699 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact433 : ¬(CompactSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact434 : LocallyCompactSpace (sp55) :=
  propLogic19 _ _ _ Shared00.fact340 Shared02.fact711 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact435 : PrespectralSpace (sp55) :=
  propLogic19 _ _ _ Shared00.fact341 Shared02.fact698 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact436 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic19 _ _ _ Shared00.fact334 Shared02.fact696 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact437 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic12 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact438 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact725 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact439 : ¬(Finite (sp55)) :=
  propLogic12 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact440 : ¬(Countable (sp55)) :=
  propLogic12 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact441 : ¬(FirstCountableTopology (sp55)) :=
  propLogic15 _ _ _ Shared02.fact708 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact442 : ¬(SecondCountableTopology (sp55)) :=
  propLogic12 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact443 : ¬(BaireSpace (sp55)) :=
  propLogic15 _ _ _ Shared02.fact693 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact444 : T0Space (sp55) :=
  propLogic19 _ _ _ Shared00.fact353 Shared02.fact717 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
private theorem fact445 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact446 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic15 _ _ _ fact445 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact447 : ¬(T1Space (sp31)) :=
  propLogic12 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact448 : ¬(T1Space (sp16)) :=
  propLogic15 _ _ _ fact447 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact450 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic15 _ _ _ fact449 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact451 : ¬(T2Space (sp31)) :=
  propLogic12 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact452 : ¬(T2Space (sp16)) :=
  propLogic15 _ _ _ fact451 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact453 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact201 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact454 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic15 _ _ _ fact453 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact455 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact456 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic15 _ _ _ fact455 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact457 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact458 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ _ fact457 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact459 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact460 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic15 _ _ _ fact459 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact461 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact462 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic15 _ _ _ fact461 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact463 : TopologyByExample.BSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact520 Shared02.fact401 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact464 : TopologyByExample.BSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact1033 fact463 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact465 : TopologyByExample.BSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact270 fact464 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact466 : TopologyByExample.CSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact1037 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact467 : TopologyByExample.CSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact273 fact466 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact468 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact191 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact469 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact284 fact468 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact470 : ¬(CompactSpace (sp16)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact471 : LocallyCompactSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact190 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact472 : LocallyCompactSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact283 fact471 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact473 : PrespectralSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact534 fact213 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact474 : PrespectralSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact683 fact473 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact475 : PrespectralSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact280 fact474 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact476 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact1109 fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic19 _ _ _ Shared03.fact277 fact476 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic15 _ _ _ fact479 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact481 : ¬(Finite (sp16)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact482 : ¬(Countable (sp16)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact483 : ¬(FirstCountableTopology (sp31)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact484 : ¬(FirstCountableTopology (sp16)) :=
  propLogic15 _ _ _ fact483 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact485 : ¬(SecondCountableTopology (sp16)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact486 : ¬(BaireSpace (sp31)) :=
  propLogic12 _ _ _ Shared03.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact487 : ¬(BaireSpace (sp16)) :=
  propLogic15 _ _ _ fact486 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact488 : T0Space (sp31) :=
  propLogic19 _ _ _ Shared03.fact241 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact489 : T0Space (sp16) :=
  propLogic19 _ _ _ Shared03.fact294 fact488 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp31)))
private theorem fact490 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic21 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact491 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic15 _ _ _ fact490 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact492 : ¬(T1Space (sp62)) :=
  propLogic14 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact493 : ¬(T1Space (sp47)) :=
  propLogic15 _ _ _ fact492 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact495 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic15 _ _ _ fact494 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact496 : ¬(T2Space (sp62)) :=
  propLogic14 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact497 : ¬(T2Space (sp47)) :=
  propLogic15 _ _ _ fact496 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact498 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact201 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact499 : ¬(TopologyByExample.DSpace (sp47)) :=
  propLogic15 _ _ _ fact498 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact500 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact501 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic15 _ _ _ fact500 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact502 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact503 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic15 _ _ _ fact502 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact504 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic21 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact505 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic15 _ _ _ fact504 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact506 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1051 Shared02.fact409 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact507 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact291 fact506 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact508 : TopologyByExample.BSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1033 Shared02.fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact509 : TopologyByExample.BSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact270 fact508 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact510 : TopologyByExample.CSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1037 Shared02.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact511 : TopologyByExample.CSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact273 fact510 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact512 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact191 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact513 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact284 fact512 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact514 : ¬(CompactSpace (sp47)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact515 : LocallyCompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact190 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact516 : LocallyCompactSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact283 fact515 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact517 : PrespectralSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact683 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact518 : PrespectralSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact280 fact517 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact519 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact1109 Shared02.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact520 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic19 _ _ _ Shared03.fact277 fact519 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic15 _ _ _ fact522 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact524 : ¬(Finite (sp47)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact525 : ¬(Countable (sp47)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact526 : ¬(FirstCountableTopology (sp62)) :=
  propLogic21 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact527 : ¬(FirstCountableTopology (sp47)) :=
  propLogic15 _ _ _ fact526 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact528 : ¬(SecondCountableTopology (sp47)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact529 : ¬(BaireSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact530 : ¬(BaireSpace (sp47)) :=
  propLogic15 _ _ _ fact529 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact531 : T0Space (sp62) :=
  propLogic64 _ _ _ Shared03.fact241 Shared02.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact532 : T0Space (sp47) :=
  propLogic19 _ _ _ Shared03.fact294 fact531 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp62)))
private theorem fact533 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic15 _ _ _ fact445 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact534 : ¬(T1Space (sp2)) :=
  propLogic12 _ _ _ Shared01.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact535 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic12 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact536 : ¬(T2Space (sp2)) :=
  propLogic12 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact537 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic15 _ _ _ fact453 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact538 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic15 _ _ _ fact455 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact539 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic15 _ _ _ fact457 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact540 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ _ fact459 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact541 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic15 _ _ _ fact461 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact542 : TopologyByExample.BSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact75 fact464 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact543 : TopologyByExample.CSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact85 fact466 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact544 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact98 fact468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact545 : CompactSpace (sp54) :=
  propLogic18 _ _ _ Shared03.fact532 fact274 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact546 : CompactSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact181 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact547 : CompactSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact89 fact546 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact548 : LocallyCompactSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact114 fact471 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact549 : PrespectralSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact93 fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact550 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact86 fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic12 _ _ _ Shared01.fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact552 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ Shared01.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact553 : ¬(Finite (sp2)) :=
  propLogic12 _ _ _ Shared01.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact554 : ¬(Countable (sp2)) :=
  propLogic12 _ _ _ Shared01.fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact555 : ¬(FirstCountableTopology (sp2)) :=
  propLogic15 _ _ _ fact483 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact556 : ¬(SecondCountableTopology (sp2)) :=
  propLogic12 _ _ _ Shared01.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact557 : ¬(BaireSpace (sp2)) :=
  propLogic15 _ _ _ fact486 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact558 : T0Space (sp2) :=
  propLogic19 _ _ _ Shared01.fact132 fact488 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp31)))
private theorem fact559 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic15 _ _ _ fact490 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact560 : ¬(T1Space (sp25)) :=
  propLogic12 _ _ _ Shared01.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact562 : ¬(T2Space (sp25)) :=
  propLogic12 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact563 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic15 _ _ _ fact498 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact564 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic15 _ _ _ fact500 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact565 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic15 _ _ _ fact502 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ _ fact504 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact567 : TopologyByExample.ScottTopologySpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact118 fact506 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact568 : TopologyByExample.BSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact75 fact508 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact569 : TopologyByExample.CSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact85 fact510 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact570 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact98 fact512 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact571 : CompactSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact181 fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact572 : CompactSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact89 fact571 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact573 : LocallyCompactSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact114 fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact574 : PrespectralSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact93 fact517 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact575 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic19 _ _ _ Shared01.fact86 fact519 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic12 _ _ _ Shared01.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact578 : ¬(Finite (sp25)) :=
  propLogic12 _ _ _ Shared01.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact579 : ¬(Countable (sp25)) :=
  propLogic12 _ _ _ Shared01.fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact580 : ¬(FirstCountableTopology (sp25)) :=
  propLogic15 _ _ _ fact526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact581 : ¬(SecondCountableTopology (sp25)) :=
  propLogic12 _ _ _ Shared01.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact582 : ¬(BaireSpace (sp25)) :=
  propLogic15 _ _ _ fact529 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact583 : T0Space (sp25) :=
  propLogic19 _ _ _ Shared01.fact132 fact531 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp62)))
private theorem fact584 : TopologicalSpace.NoetherianSpace (sp31) :=
  propLogic19 _ _ _ Shared03.fact180 fact309 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact585 : ¬(Finite (sp31)) :=
  propLogic12 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact586 : ¬(Countable (sp31)) :=
  propLogic15 _ _ _ fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact587 : ¬(SecondCountableTopology (sp31)) :=
  propLogic15 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp54)))
private theorem fact588 : TopologicalSpace.NoetherianSpace (sp62) :=
  propLogic64 _ _ _ Shared03.fact180 Shared02.fact403 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact589 : ¬(Finite (sp62)) :=
  propLogic14 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact590 : ¬(Countable (sp62)) :=
  propLogic21 _ _ _ Shared02.fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact591 : ¬(SecondCountableTopology (sp62)) :=
  propLogic21 _ _ _ Shared02.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact592 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1060 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact593 : ¬(T1Space (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1062 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1049 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact595 : ¬(T2Space (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1063 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact596 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1046 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1064 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1059 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact599 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic12 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact600 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact601 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact602 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact603 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic19 _ _ _ Shared00.fact342 Shared03.fact1044 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact604 : ¬(CompactSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact605 : LocallyCompactSpace (sp27) :=
  propLogic19 _ _ _ Shared00.fact340 Shared03.fact1050 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact606 : PrespectralSpace (sp27) :=
  propLogic19 _ _ _ Shared00.fact341 Shared03.fact1043 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact607 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1040 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact608 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic12 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact610 : ¬(Finite (sp27)) :=
  propLogic12 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact611 : ¬(Countable (sp27)) :=
  propLogic12 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact612 : FirstCountableTopology (sp27) :=
  propLogic19 _ _ _ Shared00.fact348 Shared03.fact1048 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact613 : ¬(SecondCountableTopology (sp27)) :=
  propLogic12 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact614 : ¬(BaireSpace (sp27)) :=
  propLogic15 _ _ _ Shared03.fact1036 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact615 : T0Space (sp27) :=
  propLogic19 _ _ _ Shared00.fact353 Shared03.fact1061 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact616 : TopologyByExample.TDSpace (sp51) :=
  propLogic19 _ _ _ Shared00.fact328 Shared01.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact617 : ¬(T1Space (sp51)) :=
  propLogic15 _ _ _ Shared01.fact567 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact618 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact557 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact619 : ¬(T2Space (sp51)) :=
  propLogic15 _ _ _ Shared01.fact568 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact620 : TopologyByExample.DSpace (sp51) :=
  propLogic19 _ _ _ Shared00.fact346 Shared01.fact554 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact569 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact622 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact563 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact623 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic12 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact624 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact625 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact626 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact627 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic19 _ _ _ Shared00.fact342 Shared01.fact551 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact628 : ¬(CompactSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact629 : LocallyCompactSpace (sp51) :=
  propLogic19 _ _ _ Shared00.fact340 Shared01.fact558 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact630 : PrespectralSpace (sp51) :=
  propLogic19 _ _ _ Shared00.fact341 Shared01.fact550 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact631 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact548 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact632 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic12 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact633 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact570 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact634 : ¬(Finite (sp51)) :=
  propLogic12 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact635 : ¬(Countable (sp51)) :=
  propLogic12 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact636 : FirstCountableTopology (sp51) :=
  propLogic19 _ _ _ Shared00.fact348 Shared01.fact556 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact637 : ¬(SecondCountableTopology (sp51)) :=
  propLogic12 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact638 : ¬(BaireSpace (sp51)) :=
  propLogic15 _ _ _ Shared01.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact639 : T0Space (sp51) :=
  propLogic19 _ _ _ Shared00.fact353 Shared01.fact565 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact640 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact592 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition641 : Nonempty TopologyByExample.OmegaOne := by
  have h1347 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition642 : Nonempty (sp27) := by
  have h1348 : Nonempty TopologyByExample.OmegaOne := condition641
  let : Nonempty TopologyByExample.OmegaOne := h1348
  have h1346 : Nonempty (sp27) := inferInstance
  exact h1346
private theorem fact643 : ¬(T1Space (sp7)) :=
  have _h1349 : Nonempty (sp27) := condition642
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1352 : Nonempty (sp27) := condition642
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact645 : ¬(T2Space (sp7)) :=
  have _h1355 : Nonempty (sp27) := condition642
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact646 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ fact596 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact647 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact597 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact648 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact598 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact649 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact599 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact650 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic16 _ _ fact600 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact651 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact601 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact652 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact602 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact653 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic20 _ _ fact603 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact654 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact655 : LocallyCompactSpace (sp7) :=
  propLogic20 _ _ fact605 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact656 : PrespectralSpace (sp7) :=
  propLogic20 _ _ fact606 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact657 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ fact607 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact658 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact608 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact659 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1384 : Nonempty (sp27) := condition642
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact660 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact610 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact661 : ¬(Countable (sp7)) :=
  propLogic16 _ _ fact611 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact662 : FirstCountableTopology (sp7) :=
  propLogic20 _ _ fact612 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact663 : ¬(SecondCountableTopology (sp7)) :=
  propLogic16 _ _ fact613 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact664 : ¬(BaireSpace (sp7)) :=
  propLogic16 _ _ fact614 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact665 : T0Space (sp7) :=
  propLogic20 _ _ fact615 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact666 : ¬(TopologyByExample.TDSpace (sp45)) :=
  propLogic12 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact667 : ¬(T1Space (sp45)) :=
  propLogic12 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact668 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic12 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact669 : ¬(T2Space (sp45)) :=
  propLogic12 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (CofiniteTopology ℕ) := by
  have h1409 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1409
  have h1408 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1409
    exact (inferInstance))
  exact h1408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := by
  have h1411 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := inferInstance
  exact h1411
private theorem fact672 : ¬(TopologyByExample.DSpace (sp65)) :=
  have _h1410 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1412 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic21 _ _ _ Shared03.fact401 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact673 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic15 _ _ _ fact672 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact674 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  have _h1417 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1418 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic24 _ _ _ _ _ Shared03.fact608 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic15 _ _ _ fact674 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  have _h1423 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1424 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared03.fact609 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic15 _ _ _ fact676 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact678 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic12 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h1431 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1432 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic24 _ _ _ _ _ Shared02.fact684 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic15 _ _ _ fact679 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h1437 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1438 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact666 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic15 _ _ _ fact681 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h1443 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1444 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact665 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic15 _ _ _ fact683 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact685 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact594 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact686 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic19 _ _ _ Shared03.fact105 fact685 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact687 : CompactSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact588 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact688 : CompactSpace (sp45) :=
  propLogic19 _ _ _ Shared03.fact92 fact687 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact689 : LocallyCompactSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact593 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact690 : LocallyCompactSpace (sp45) :=
  propLogic19 _ _ _ Shared03.fact104 fact689 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact691 : PrespectralSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact591 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact692 : PrespectralSpace (sp45) :=
  propLogic19 _ _ _ Shared03.fact535 fact691 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact693 : TopologicalSpace.NoetherianSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact590 Shared03.fact394 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact694 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic0 _ _ fact693 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (sp65)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic19 _ _ _ Shared02.fact995 fact694 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact696 : TopologicalSpace.NoetherianSpace (sp45) :=
  propLogic19 _ _ _ Shared03.fact85 fact693 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact697 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic12 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact698 : ¬(Finite (sp45)) :=
  propLogic12 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact699 : ¬(Countable (sp65)) :=
  have _h1477 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1478 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic21 _ _ _ Shared03.fact400 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact700 : ¬(Countable (sp45)) :=
  propLogic15 _ _ _ fact699 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact701 : FirstCountableTopology (sp65) :=
  propLogic18 _ _ _ Shared03.fact601 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact702 : FirstCountableTopology (sp45) :=
  propLogic19 _ _ _ Shared03.fact550 fact701 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact703 : ¬(SecondCountableTopology (sp65)) :=
  have _h1487 : Nonempty (CofiniteTopology ℕ) := condition670
  propLogic22 _ _ Shared03.fact407 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact704 : ¬(SecondCountableTopology (sp45)) :=
  propLogic15 _ _ _ fact703 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact705 : ¬(BaireSpace (sp65)) :=
  have _h1492 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1493 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic54 _ _ _ _ _ _ _ Shared03.fact584 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact706 : ¬(BaireSpace (sp45)) :=
  propLogic15 _ _ _ fact705 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact707 : T0Space (sp65) :=
  propLogic18 _ _ _ Shared03.fact613 Shared03.fact406 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact708 : T0Space (sp45) :=
  propLogic19 _ _ _ Shared03.fact153 fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp65)))
private theorem fact709 : TopologyByExample.TDSpace (sp65) :=
  propLogic18 _ _ _ Shared03.fact611 Shared03.fact410 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact710 : ¬(T1Space (sp65)) :=
  have _h1503 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1504 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic21 _ _ _ Shared03.fact411 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1507 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1508 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic50 _ _ _ Shared02.fact709 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact712 : ¬(T2Space (sp65)) :=
  have _h1511 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1512 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact720 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact713 : ¬(AlexandrovDiscrete (sp65)) :=
  have _h1515 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1516 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact663 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact714 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1519 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1520 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact724 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact715 : ¬(Finite (sp65)) :=
  have _h1523 : Nonempty (CofiniteTopology ℕ) := condition670
  have _h1524 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  propLogic14 _ _ _ Shared02.fact706 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact716 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic58 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact717 : ¬(T1Space (sp36)) :=
  propLogic58 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic58 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact719 : ¬(T2Space (sp36)) :=
  propLogic58 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact720 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact201 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact721 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic59 _ _ _ fact720 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact722 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact723 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic59 _ _ _ fact722 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact724 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic59 _ _ _ fact724 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic58 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact727 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1051 Shared03.fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact728 : TopologyByExample.ScottTopologySpace (sp36) :=
  propLogic63 _ _ _ Shared02.fact1029 fact727 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact729 : TopologyByExample.BSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1033 Shared03.fact391 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact730 : TopologyByExample.BSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact102 fact729 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact731 : TopologyByExample.CSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1037 Shared03.fact393 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact732 : TopologyByExample.CSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact103 fact731 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact191 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact734 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact105 fact733 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact735 : CompactSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact181 Shared03.fact396 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact736 : CompactSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact92 fact735 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact737 : LocallyCompactSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact190 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact738 : LocallyCompactSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact104 fact737 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact739 : PrespectralSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact683 Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact740 : PrespectralSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact535 fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact741 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact1109 Shared03.fact395 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact742 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic63 _ _ _ Shared02.fact995 fact741 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact743 : TopologicalSpace.NoetherianSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact180 Shared03.fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact744 : TopologicalSpace.NoetherianSpace (sp36) :=
  propLogic63 _ _ _ Shared03.fact85 fact743 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic58 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact746 : ¬(Finite (sp36)) :=
  propLogic58 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact747 : ¬(Countable (sp59)) :=
  propLogic21 _ _ _ Shared03.fact400 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact748 : ¬(Countable (sp36)) :=
  propLogic59 _ _ _ fact747 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact749 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared03.fact744 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact750 : FirstCountableTopology (sp36) :=
  propLogic63 _ _ _ Shared03.fact550 fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact751 : ¬(SecondCountableTopology (sp59)) :=
  propLogic21 _ _ _ Shared03.fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact752 : ¬(SecondCountableTopology (sp36)) :=
  propLogic59 _ _ _ fact751 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact753 : ¬(BaireSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact675 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact754 : ¬(BaireSpace (sp36)) :=
  propLogic59 _ _ _ fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact755 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact241 Shared03.fact406 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact756 : T0Space (sp36) :=
  propLogic63 _ _ _ Shared03.fact153 fact755 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp59)))
private theorem fact757 : TopologyByExample.TDSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact751 Shared03.fact410 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact758 : ¬(T1Space (sp59)) :=
  propLogic14 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact695 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact760 : ¬(T2Space (sp59)) :=
  propLogic14 _ _ _ Shared03.fact711 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact761 : AlexandrovDiscrete (sp59) :=
  propLogic64 _ _ _ Shared03.fact189 Shared03.fact390 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact762 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact715 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact763 : ¬(Finite (sp59)) :=
  propLogic14 _ _ _ Shared03.fact692 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact764 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact60 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact765 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic15 _ _ _ fact764 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact766 : ¬(T1Space (sp17)) :=
  propLogic12 _ _ _ Shared02.fact787 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact767 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic12 _ _ _ Shared00.fact430 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact768 : ¬(T2Space (sp17)) :=
  propLogic12 _ _ _ Shared00.fact441 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact769 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic58 _ _ _ Shared03.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact770 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic15 _ _ _ fact769 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact771 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact65 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact772 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic15 _ _ _ fact771 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact773 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact58 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact774 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic15 _ _ _ fact773 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact775 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic59 _ _ _ Shared03.fact27 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact776 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ _ fact775 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact777 : TopologyByExample.ScottTopologySpace (sp37) :=
  propLogic63 _ _ _ Shared03.fact405 Shared03.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact778 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic19 _ _ _ Shared00.fact435 fact777 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact780 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic15 _ _ _ fact779 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact781 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact34 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact782 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic15 _ _ _ fact781 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact783 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact43 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic15 _ _ _ fact783 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact785 : ¬(CompactSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact38 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact786 : ¬(CompactSpace (sp17)) :=
  propLogic15 _ _ _ fact785 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact787 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact49 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact788 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic15 _ _ _ fact787 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact789 : ¬(PrespectralSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact42 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact790 : ¬(PrespectralSpace (sp17)) :=
  propLogic15 _ _ _ fact789 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact791 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact173 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic12 _ _ _ Shared03.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic12 _ _ _ Shared00.fact443 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact794 : ¬(Finite (sp17)) :=
  propLogic12 _ _ _ Shared00.fact427 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact795 : ¬(Countable (sp37)) :=
  propLogic58 _ _ _ Shared03.fact400 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact796 : ¬(Countable (sp17)) :=
  propLogic15 _ _ _ fact795 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact797 : ¬(FirstCountableTopology (sp37)) :=
  propLogic59 _ _ _ Shared03.fact46 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact798 : ¬(FirstCountableTopology (sp17)) :=
  propLogic15 _ _ _ fact797 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact799 : ¬(SecondCountableTopology (sp37)) :=
  propLogic59 _ _ _ Shared03.fact55 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact800 : ¬(SecondCountableTopology (sp17)) :=
  propLogic15 _ _ _ fact799 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact801 : BaireSpace (sp37) :=
  propLogic63 _ _ _ Shared03.fact392 Shared03.fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact802 : BaireSpace (sp17) :=
  propLogic19 _ _ _ Shared03.fact980 fact801 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact803 : T0Space (sp37) :=
  propLogic63 _ _ _ Shared03.fact406 Shared03.fact62 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact804 : T0Space (sp17) :=
  propLogic19 _ _ _ Shared03.fact239 fact803 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp37)))
private theorem fact805 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ fact765 («conditional_rule.open-extension-t-d» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition806 : Nonempty (sp17) := by
  have h1708 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  let : Nonempty TopologyByExample.PosetTwoZeros := h1708
  have h1707 : Nonempty (sp17) := inferInstance
  exact h1707
private theorem fact807 : ¬(T1Space (sp5)) :=
  have _h1709 : Nonempty (sp17) := condition806
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp17)))
private theorem fact808 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1712 : Nonempty (sp17) := condition806
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp17)))
private theorem fact809 : ¬(T2Space (sp5)) :=
  have _h1715 : Nonempty (sp17) := condition806
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp17)))
private theorem fact810 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic16 _ _ fact770 («conditional_rule.open-extension-d-space» (X := (sp17)))
private theorem fact811 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ fact772 («conditional_rule.open-extension-well-filtered» (X := (sp17)))
private theorem fact812 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ fact774 («conditional_rule.open-extension-sober» (X := (sp17)))
private theorem fact813 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact776 («conditional_rule.open-extension-alexandrov» (X := (sp17)))
private theorem fact814 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic20 _ _ fact778 («conditional_rule.open-extension-scott» (X := (sp17)))
private theorem fact815 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ fact780 («conditional_rule.open-extension-b-space» (X := (sp17)))
private theorem fact816 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ fact782 («conditional_rule.open-extension-c-space» (X := (sp17)))
private theorem fact817 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic16 _ _ fact784 («conditional_rule.open-extension-core-compact» (X := (sp17)))
private theorem fact818 : CompactSpace (sp5) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp17)))
private theorem fact819 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic16 _ _ fact788 («conditional_rule.open-extension-locally-compact» (X := (sp17)))
private theorem fact820 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ fact790 («conditional_rule.open-extension-compact-open-basis» (X := (sp17)))
private theorem fact821 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ fact791 («conditional_rule.open-extension-coherent» (X := (sp17)))
private theorem fact822 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ fact792 («conditional_rule.open-extension-noetherian» (X := (sp17)))
private theorem fact823 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1744 : Nonempty (sp17) := condition806
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp17)))
private theorem fact824 : ¬(Finite (sp5)) :=
  propLogic16 _ _ fact794 («conditional_rule.open-extension-finite» (X := (sp17)))
private theorem fact825 : ¬(Countable (sp5)) :=
  propLogic16 _ _ fact796 («conditional_rule.open-extension-countable» (X := (sp17)))
private theorem fact826 : ¬(FirstCountableTopology (sp5)) :=
  propLogic16 _ _ fact798 («conditional_rule.open-extension-first-countable» (X := (sp17)))
private theorem fact827 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ fact800 («conditional_rule.open-extension-second-countable» (X := (sp17)))
private theorem fact828 : BaireSpace (sp5) :=
  propLogic20 _ _ fact802 («conditional_rule.open-extension-baire» (X := (sp17)))
private theorem fact829 : T0Space (sp5) :=
  propLogic20 _ _ fact804 («conditional_rule.open-extension-t0» (X := (sp17)))
private theorem fact830 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic42 _ _ Shared00.fact323 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact831 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact832 : TopologyByExample.TDSpace (sp60) :=
  propLogic38 _ _ _ Shared01.fact243 fact831 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact833 : T1Space (sp60) :=
  propLogic38 _ _ _ Shared01.fact242 fact830 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h1768 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1768
  have h1769 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1768
    exact (inferInstance))
  let : Nonempty Bool := h1769
  have h1767 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h1768
    let h_nonempty := h1769
    exact (inferInstance))
  exact h1767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition835 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h1771 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h1771
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1770 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1772 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic100 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact837 : ¬(T2Space (sp60)) :=
  have _h1775 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1776 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact838 : TopologyByExample.DSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact839 : TopologyByExample.DSpace (sp60) :=
  propLogic38 _ _ _ Shared01.fact255 fact838 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact840 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ Shared00.fact322 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact841 : TopologyByExample.SoberSpace (sp60) :=
  propLogic38 _ _ _ Shared01.fact260 fact840 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact842 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic3 _ _ fact841 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp60)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1789 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1790 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h1793 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1794 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic78 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h1797 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1798 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h1801 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1802 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact847 : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic101 _ _ _ _ Shared00.fact322 Shared00.fact337 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
private theorem fact848 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic17 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact849 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact848 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact850 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic18 _ _ _ fact847 fact849 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact851 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic38 _ _ _ Shared01.fact252 fact851 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact853 : ¬(CompactSpace (sp60)) :=
  have _h1817 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1818 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact854 : LocallyCompactSpace (sp60) :=
  propLogic38 _ _ _ Shared01.fact251 fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact855 : ¬(PrespectralSpace (sp60)) :=
  have _h1823 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1824 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact856 : ¬(TopologyByExample.CoherentSpace (sp60)) :=
  have _h1827 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1828 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic61 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact857 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h1831 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1832 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact858 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h1835 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1836 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact859 : ¬(Finite (sp60)) :=
  have _h1839 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1840 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact860 : ¬(Countable (sp60)) :=
  have _h1843 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1844 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact861 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
private theorem fact862 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact861 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
private theorem fact863 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic33 _ _ _ fact862 Shared00.fact335 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact864 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic117 _ _ _ Shared00.fact323 fact863 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact865 : ¬(FirstCountableTopology (sp60)) :=
  have _h1853 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  propLogic22 _ _ fact864 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact866 : ¬(SecondCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ Shared00.fact351 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact867 : ¬(SecondCountableTopology (sp60)) :=
  have _h1858 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  propLogic22 _ _ fact866 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact868 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic45 _ _ _ _ _ _ _ _ _ _ Shared00.fact322 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OmegaOne)))
private theorem fact869 : BaireSpace (sp60) :=
  have _h1863 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition834
  have _h1864 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic56 _ _ _ _ _ _ _ Shared01.fact241 fact850 fact868 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact870 : T0Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic42 _ _ Shared00.fact353 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact871 : T0Space (sp60) :=
  propLogic38 _ _ _ Shared01.fact261 fact870 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact872 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic16 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact873 : ¬(T1Space (sp0)) :=
  have _h1873 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact874 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h1876 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact875 : ¬(T2Space (sp0)) :=
  have _h1879 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact876 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic16 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact877 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic16 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact878 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic16 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact879 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic13 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact880 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic25 _ _ _ fact12 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact881 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic16 _ _ fact13 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact882 : TopologyByExample.CSpace (sp0) :=
  propLogic20 _ _ fact16 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact883 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic20 _ _ fact21 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact884 : ¬(CompactSpace (sp0)) :=
  propLogic16 _ _ fact22 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact885 : LocallyCompactSpace (sp0) :=
  propLogic20 _ _ fact25 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact886 : ¬(PrespectralSpace (sp0)) :=
  propLogic16 _ _ fact26 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact887 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic16 _ _ fact28 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact888 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic16 _ _ fact29 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact889 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h1908 : Nonempty (sp8) := condition88
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact890 : ¬(Finite (sp0)) :=
  propLogic16 _ _ fact31 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact891 : ¬(Countable (sp0)) :=
  propLogic16 _ _ fact32 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact892 : ¬(FirstCountableTopology (sp0)) :=
  propLogic16 _ _ fact35 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact893 : ¬(SecondCountableTopology (sp0)) :=
  propLogic16 _ _ fact38 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact894 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact895 : T0Space (sp0) :=
  propLogic20 _ _ fact42 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact896 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact843 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact897 : ¬(T1Space (sp4)) :=
  propLogic58 _ _ _ Shared00.fact845 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact898 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact837 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact899 : ¬(T2Space (sp4)) :=
  propLogic58 _ _ _ Shared00.fact847 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact900 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact648 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact901 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic59 _ _ _ fact900 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact902 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact903 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic59 _ _ _ fact902 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact904 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact905 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic59 _ _ _ fact904 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic58 _ _ _ Shared00.fact812 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact907 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact1012 fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact908 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact841 fact907 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact909 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact815 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact910 : TopologyByExample.CSpace (sp38) :=
  propLogic63 _ _ _ Shared01.fact267 fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact911 : TopologyByExample.CSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact823 fact910 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact912 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact995 fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact830 fact912 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact914 : ¬(CompactSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact827 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact915 : LocallyCompactSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact994 fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact916 : LocallyCompactSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact838 fact915 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact917 : ¬(PrespectralSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact828 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact918 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic59 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact919 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic59 _ _ _ fact918 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact839 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic58 _ _ _ Shared00.fact849 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact922 : ¬(Finite (sp4)) :=
  propLogic58 _ _ _ Shared00.fact832 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact923 : ¬(Countable (sp4)) :=
  propLogic58 _ _ _ Shared00.fact831 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact924 : ¬(FirstCountableTopology (sp38)) :=
  propLogic59 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact925 : ¬(FirstCountableTopology (sp4)) :=
  propLogic59 _ _ _ fact924 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact926 : ¬(SecondCountableTopology (sp4)) :=
  propLogic58 _ _ _ Shared00.fact842 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact927 : BaireSpace (sp63) :=
  have _h1987 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h1988 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic56 _ _ _ _ _ _ _ Shared03.fact980 fact17 Shared02.fact417 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact928 : BaireSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact644 fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact929 : BaireSpace (sp4) :=
  propLogic63 _ _ _ Shared00.fact822 fact928 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact930 : T0Space (sp38) :=
  propLogic63 _ _ _ Shared03.fact657 fact84 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact931 : T0Space (sp4) :=
  propLogic63 _ _ _ Shared00.fact844 fact930 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp38)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic15 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact933 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic15 _ _ _ fact932 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact934 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact935 : ¬(T1Space (sp21)) :=
  propLogic15 _ _ _ fact934 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ fact48 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic15 _ _ _ fact936 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact938 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ fact50 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact939 : ¬(T2Space (sp21)) :=
  propLogic15 _ _ _ fact938 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact940 : TopologyByExample.DSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact717 fact58 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact941 : TopologyByExample.DSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact287 fact940 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact942 : TopologyByExample.SoberSpace (sp63) :=
  propLogic38 _ _ _ Shared00.fact437 Shared02.fact411 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact943 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic3 _ _ fact942 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact944 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact719 fact943 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact945 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact296 fact944 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact946 : TopologyByExample.SoberSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact718 fact942 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact947 : TopologyByExample.SoberSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact293 fact946 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact948 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic15 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact949 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic15 _ _ _ fact948 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact950 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact1154 fact59 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact951 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact291 fact950 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact953 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic15 _ _ _ fact952 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact954 : TopologyByExample.CSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact715 fact57 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact955 : TopologyByExample.CSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact273 fact954 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact956 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact733 fact63 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact957 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact284 fact956 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact958 : ¬(CompactSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact959 : LocallyCompactSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact716 fact66 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact960 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact283 fact959 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact961 : ¬(PrespectralSpace (sp34)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact962 : ¬(PrespectralSpace (sp21)) :=
  propLogic15 _ _ _ fact961 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact963 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact964 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic15 _ _ _ fact963 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact965 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact966 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic15 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact967 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic15 _ _ _ fact966 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact968 : ¬(Finite (sp21)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact969 : ¬(Countable (sp21)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact970 : ¬(FirstCountableTopology (sp34)) :=
  propLogic15 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact971 : ¬(FirstCountableTopology (sp21)) :=
  propLogic15 _ _ _ fact970 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact972 : ¬(SecondCountableTopology (sp21)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact973 : BaireSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact1148 fact927 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact974 : BaireSpace (sp21) :=
  propLogic19 _ _ _ Shared03.fact272 fact973 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact975 : T0Space (sp34) :=
  propLogic19 _ _ _ Shared01.fact703 fact84 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact976 : T0Space (sp21) :=
  propLogic19 _ _ _ Shared03.fact294 fact975 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp34)))
private theorem fact977 : TopologyByExample.TDSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact725 fact831 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact978 : T1Space (sp66) :=
  propLogic38 _ _ _ Shared03.fact724 fact830 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition979 : Nonempty TopologyByExample.Telophase := by
  have h2091 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2091
private theorem fact980 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2092 : Nonempty TopologyByExample.Telophase := condition979
  have _h2093 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic100 _ _ _ Shared00.fact998 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact981 : ¬(T2Space (sp66)) :=
  have _h2096 : Nonempty TopologyByExample.Telophase := condition979
  have _h2097 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared00.fact1003 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact982 : TopologyByExample.DSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact1160 fact838 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact983 : TopologyByExample.SoberSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact1178 fact840 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact984 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic3 _ _ fact983 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact985 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact864 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact986 : ¬(AlexandrovDiscrete (sp66)) :=
  have _h2108 : Nonempty TopologyByExample.Telophase := condition979
  have _h2109 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact985 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact831 fact985 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact988 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  have _h2114 : Nonempty TopologyByExample.Telophase := condition979
  have _h2115 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic80 _ _ _ _ _ fact987 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact989 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact831 fact985 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact990 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact991 : ¬(TopologyByExample.BSpace (sp66)) :=
  have _h2122 : Nonempty TopologyByExample.Telophase := condition979
  have _h2123 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact990 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact992 : ¬(TopologyByExample.CSpace (sp66)) :=
  have _h2126 : Nonempty TopologyByExample.Telophase := condition979
  have _h2127 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact989 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact993 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact734 fact851 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact994 : CompactSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact730 fact848 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact995 : LocallyCompactSpace (sp66) :=
  propLogic38 _ _ _ Shared03.fact733 fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact996 : ¬(PrespectralSpace (sp66)) :=
  have _h2136 : Nonempty TopologyByExample.Telophase := condition979
  have _h2137 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared03.fact717 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact997 : ¬(TopologyByExample.CoherentSpace (sp66)) :=
  have _h2140 : Nonempty TopologyByExample.Telophase := condition979
  have _h2141 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic61 _ _ _ _ _ Shared03.fact728 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact998 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic22 _ _ Shared00.fact349 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OmegaOne)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  have _h2146 : Nonempty TopologyByExample.Telophase := condition979
  have _h2147 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact998 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2150 : Nonempty TopologyByExample.Telophase := condition979
  have _h2151 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared00.fact1005 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1001 : ¬(Finite (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ Shared00.fact347 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1002 : ¬(Finite (sp66)) :=
  have _h2156 : Nonempty TopologyByExample.Telophase := condition979
  have _h2157 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact1001 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1003 : ¬(Countable (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic46 _ _ Shared00.fact345 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1004 : ¬(Countable (sp66)) :=
  have _h2162 : Nonempty TopologyByExample.Telophase := condition979
  have _h2163 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact1003 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1005 : ¬(FirstCountableTopology (sp66)) :=
  have _h2166 : Nonempty TopologyByExample.Telophase := condition979
  propLogic22 _ _ fact864 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1006 : ¬(SecondCountableTopology (sp66)) :=
  have _h2169 : Nonempty TopologyByExample.Telophase := condition979
  propLogic22 _ _ fact866 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1007 : BaireSpace (sp66) :=
  have _h2172 : Nonempty TopologyByExample.Telophase := condition979
  have _h2173 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic56 _ _ _ _ _ _ _ Shared02.fact792 fact850 fact868 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1008 : T0Space (sp66) :=
  propLogic38 _ _ _ Shared03.fact753 fact870 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1009 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic59 _ _ _ fact286 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1010 : ¬(T1Space (sp6)) :=
  propLogic59 _ _ _ fact288 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic59 _ _ _ fact290 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1012 : ¬(T2Space (sp6)) :=
  propLogic59 _ _ _ fact292 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1013 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic59 _ _ _ fact294 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic59 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic59 _ _ _ fact298 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic59 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic59 _ _ _ fact10 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact712 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1019 : TopologyByExample.CSpace (sp6) :=
  propLogic63 _ _ _ Shared01.fact724 fact14 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic63 _ _ _ Shared01.fact734 fact19 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1021 : CompactSpace (sp6) :=
  propLogic63 _ _ _ Shared01.fact729 fact545 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1022 : LocallyCompactSpace (sp6) :=
  propLogic63 _ _ _ Shared01.fact740 fact23 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1023 : ¬(PrespectralSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact730 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact726 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic58 _ _ _ Shared01.fact742 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic59 _ _ _ fact313 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1027 : ¬(Finite (sp6)) :=
  propLogic59 _ _ _ fact315 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1028 : ¬(Countable (sp6)) :=
  propLogic59 _ _ _ fact317 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1029 : ¬(FirstCountableTopology (sp6)) :=
  propLogic59 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1030 : ¬(SecondCountableTopology (sp6)) :=
  propLogic59 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1031 : BaireSpace (sp54) :=
  have _h2223 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition8
  have _h2224 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition9
  propLogic51 _ _ _ _ _ _ _ Shared03.fact522 fact17 Shared02.fact417 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1032 : BaireSpace (sp6) :=
  propLogic63 _ _ _ Shared01.fact720 fact1031 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1033 : T0Space (sp6) :=
  propLogic63 _ _ _ Shared01.fact747 fact40 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp54)))
private theorem fact1034 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic59 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1035 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic15 _ _ _ fact1034 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1036 : ¬(T1Space (sp38)) :=
  propLogic58 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1037 : ¬(T1Space (sp11)) :=
  propLogic15 _ _ _ fact1036 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1038 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact1006 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1039 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic15 _ _ _ fact1038 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1040 : ¬(T2Space (sp38)) :=
  propLogic58 _ _ _ Shared03.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1041 : ¬(T2Space (sp11)) :=
  propLogic15 _ _ _ fact1040 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1042 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic15 _ _ _ fact900 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1043 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic15 _ _ _ fact902 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1044 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic15 _ _ _ fact904 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1045 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic59 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic15 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1047 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact1154 fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1049 : TopologyByExample.CSpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact715 fact910 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact733 fact912 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1051 : CompactSpace (sp38) :=
  propLogic63 _ _ _ Shared01.fact270 fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1052 : CompactSpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact728 fact1051 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1053 : LocallyCompactSpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact716 fact915 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1054 : ¬(PrespectralSpace (sp11)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1055 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic15 _ _ _ fact918 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic59 _ _ _ fact71 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1057 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic15 _ _ _ fact1056 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1058 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic58 _ _ _ Shared03.fact1029 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1059 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic15 _ _ _ fact1058 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1060 : ¬(Finite (sp38)) :=
  propLogic58 _ _ _ Shared03.fact1001 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1061 : ¬(Finite (sp11)) :=
  propLogic15 _ _ _ fact1060 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1062 : ¬(Countable (sp38)) :=
  propLogic59 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1063 : ¬(Countable (sp11)) :=
  propLogic15 _ _ _ fact1062 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1064 : ¬(FirstCountableTopology (sp11)) :=
  propLogic15 _ _ _ fact924 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1065 : ¬(SecondCountableTopology (sp38)) :=
  propLogic59 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1066 : ¬(SecondCountableTopology (sp11)) :=
  propLogic15 _ _ _ fact1065 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1067 : BaireSpace (sp11) :=
  propLogic19 _ _ _ Shared01.fact1148 fact928 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1068 : T0Space (sp11) :=
  propLogic19 _ _ _ Shared01.fact703 fact930 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp38)))
private theorem fact1069 : CompactSpace (sp34) :=
  propLogic19 _ _ _ Shared01.fact728 fact275 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1070 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic15 _ _ _ fact71 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1071 : ¬(Finite (sp34)) :=
  propLogic15 _ _ _ fact75 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1072 : ¬(Countable (sp34)) :=
  propLogic15 _ _ _ fact77 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1073 : ¬(SecondCountableTopology (sp34)) :=
  propLogic15 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp63)))
private theorem fact1074 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact646 («conditional_rule.sum-t-d» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1075 : ¬(T1Space (sp13)) :=
  propLogic59 _ _ _ Shared02.fact649 («conditional_rule.sum-t1» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1076 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact640 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1077 : ¬(T2Space (sp13)) :=
  propLogic59 _ _ _ Shared02.fact651 («conditional_rule.sum-t2» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1078 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact634 («conditional_rule.sum-d-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1079 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact652 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact644 («conditional_rule.sum-sober» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic59 _ _ _ Shared02.fact614 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact642 («conditional_rule.sum-scott» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact617 («conditional_rule.sum-b-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact624 («conditional_rule.sum-c-space» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1085 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic63 _ _ _ Shared00.fact621 Shared02.fact631 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1086 : ¬(CompactSpace (sp13)) :=
  propLogic58 _ _ _ Shared00.fact618 («conditional_rule.sum-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1087 : LocallyCompactSpace (sp13) :=
  propLogic63 _ _ _ Shared00.fact625 Shared02.fact641 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1088 : PrespectralSpace (sp13) :=
  propLogic63 _ _ _ Shared00.fact619 Shared02.fact629 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1089 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic58 _ _ _ Shared00.fact617 («conditional_rule.sum-coherent» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic58 _ _ _ Shared00.fact627 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1091 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic59 _ _ _ Shared02.fact659 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1092 : ¬(Finite (sp13)) :=
  propLogic59 _ _ _ Shared02.fact637 («conditional_rule.sum-finite» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1093 : ¬(Countable (sp13)) :=
  propLogic59 _ _ _ Shared02.fact633 («conditional_rule.sum-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1094 : ¬(FirstCountableTopology (sp13)) :=
  propLogic59 _ _ _ Shared02.fact638 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1095 : ¬(SecondCountableTopology (sp13)) :=
  propLogic59 _ _ _ Shared02.fact643 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1096 : BaireSpace (sp13) :=
  propLogic63 _ _ _ Shared00.fact615 Shared02.fact623 («conditional_rule.sum-baire» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1097 : T0Space (sp13) :=
  propLogic63 _ _ _ Shared00.fact629 Shared02.fact648 («conditional_rule.sum-t0» (X := ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1098 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact724 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1099 : ¬(T1Space (sp53)) :=
  propLogic59 _ _ _ Shared00.fact726 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1100 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact720 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1101 : ¬(T2Space (sp53)) :=
  propLogic59 _ _ _ Shared00.fact727 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1102 : TopologyByExample.DSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact346 Shared00.fact717 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1103 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact354 Shared00.fact728 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1104 : TopologyByExample.SoberSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact352 Shared00.fact722 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1105 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic58 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1106 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic58 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1107 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic58 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1108 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic58 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1109 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact342 Shared00.fact714 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1110 : ¬(CompactSpace (sp53)) :=
  propLogic58 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1111 : LocallyCompactSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact340 Shared00.fact721 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1112 : PrespectralSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact341 Shared00.fact712 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1113 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact711 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1114 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic58 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1115 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic59 _ _ _ Shared00.fact729 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1116 : ¬(Finite (sp53)) :=
  propLogic58 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1117 : ¬(Countable (sp53)) :=
  propLogic58 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1118 : ¬(FirstCountableTopology (sp53)) :=
  propLogic59 _ _ _ Shared00.fact719 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1119 : ¬(SecondCountableTopology (sp53)) :=
  propLogic58 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1120 : BaireSpace (sp53) :=
  propLogic63 _ _ _ Shared00.fact332 Shared00.fact710 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1121 : T0Space (sp53) :=
  propLogic63 _ _ _ Shared00.fact353 Shared00.fact725 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))
private theorem fact1122 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic59 _ _ _ fact286 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1123 : ¬(T1Space (sp15)) :=
  propLogic59 _ _ _ fact288 («conditional_rule.sum-t1» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1124 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic59 _ _ _ fact290 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1125 : ¬(T2Space (sp15)) :=
  propLogic59 _ _ _ fact292 («conditional_rule.sum-t2» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1126 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic59 _ _ _ fact294 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic59 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1128 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic59 _ _ _ fact298 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic59 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1130 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic59 _ _ _ fact10 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1131 : TopologyByExample.BSpace (sp15) :=
  propLogic63 _ _ _ Shared00.fact635 fact463 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1132 : TopologyByExample.CSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact1014 fact14 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1133 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact996 fact19 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1134 : ¬(CompactSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact986 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1135 : LocallyCompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact1008 fact23 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1136 : PrespectralSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact992 fact473 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact984 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic58 _ _ _ Shared03.fact1010 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic59 _ _ _ fact313 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1140 : ¬(Finite (sp15)) :=
  propLogic59 _ _ _ fact315 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1141 : ¬(Countable (sp15)) :=
  propLogic59 _ _ _ fact317 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1142 : ¬(FirstCountableTopology (sp15)) :=
  propLogic59 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1143 : ¬(SecondCountableTopology (sp15)) :=
  propLogic59 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1144 : BaireSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact982 fact1031 («conditional_rule.sum-baire» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1145 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared03.fact1022 fact40 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) (Y := (sp54)))
private theorem fact1146 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic15 _ _ _ fact1034 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1147 : ¬(T1Space (sp22)) :=
  propLogic15 _ _ _ fact1036 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic15 _ _ _ fact1038 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1149 : ¬(T2Space (sp22)) :=
  propLogic15 _ _ _ fact1040 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1150 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic15 _ _ _ fact900 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1151 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic15 _ _ _ fact902 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1152 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic15 _ _ _ fact904 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic15 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1154 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact291 fact907 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1155 : TopologyByExample.BSpace (sp38) :=
  propLogic63 _ _ _ Shared01.fact265 fact203 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1156 : TopologyByExample.BSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact270 fact1155 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1157 : TopologyByExample.CSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact273 fact910 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact284 fact912 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1159 : ¬(CompactSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1160 : LocallyCompactSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact283 fact915 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1161 : PrespectralSpace (sp38) :=
  propLogic63 _ _ _ Shared03.fact989 fact214 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp63)))
private theorem fact1162 : PrespectralSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact280 fact1161 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1163 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic15 _ _ _ fact918 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic15 _ _ _ fact1058 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1166 : ¬(Finite (sp22)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1167 : ¬(Countable (sp22)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1168 : ¬(FirstCountableTopology (sp22)) :=
  propLogic15 _ _ _ fact924 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1169 : ¬(SecondCountableTopology (sp22)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1170 : BaireSpace (sp22) :=
  propLogic19 _ _ _ Shared03.fact272 fact928 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1171 : T0Space (sp22) :=
  propLogic19 _ _ _ Shared03.fact294 fact930 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp38)))
private theorem fact1172 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic15 _ _ _ fact44 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1173 : ¬(T1Space (sp48)) :=
  propLogic15 _ _ _ fact46 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic15 _ _ _ fact48 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1175 : ¬(T2Space (sp48)) :=
  propLogic15 _ _ _ fact50 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1176 : TopologyByExample.DSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact287 fact58 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1177 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact296 fact943 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1178 : TopologyByExample.SoberSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact293 fact942 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic15 _ _ _ fact55 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1180 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact291 fact59 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1181 : TopologyByExample.BSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact270 fact203 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1182 : TopologyByExample.CSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact273 fact57 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1183 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact284 fact63 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1184 : ¬(CompactSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1185 : LocallyCompactSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact283 fact66 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1186 : PrespectralSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact280 fact214 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1187 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic15 _ _ _ fact69 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic15 _ _ _ fact73 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1190 : ¬(Finite (sp48)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1191 : ¬(Countable (sp48)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1192 : ¬(FirstCountableTopology (sp48)) :=
  propLogic15 _ _ _ fact79 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1193 : ¬(SecondCountableTopology (sp48)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1194 : BaireSpace (sp48) :=
  propLogic19 _ _ _ Shared03.fact272 fact927 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1195 : T0Space (sp48) :=
  propLogic19 _ _ _ Shared03.fact294 fact84 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp63)))
private theorem fact1196 : TopologyByExample.TDSpace (sp64) :=
  propLogic38 _ _ _ Shared02.fact781 fact831 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1197 : ¬(T1Space (sp64)) :=
  have _h2556 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2557 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared02.fact787 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2560 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2561 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic100 _ _ _ Shared00.fact430 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1199 : ¬(T2Space (sp64)) :=
  have _h2564 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2565 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared00.fact441 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1200 : TopologyByExample.DSpace (sp64) :=
  propLogic38 _ _ _ Shared03.fact1015 fact838 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1201 : TopologyByExample.SoberSpace (sp64) :=
  propLogic38 _ _ _ Shared00.fact437 fact840 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1202 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic3 _ _ fact1201 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h2574 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2575 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact985 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h2578 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2579 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic80 _ _ _ _ _ fact987 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h2582 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2583 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact990 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h2586 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2587 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact989 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1207 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic38 _ _ _ Shared03.fact187 fact851 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1208 : CompactSpace (sp64) :=
  propLogic38 _ _ _ Shared03.fact178 fact848 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1209 : LocallyCompactSpace (sp64) :=
  propLogic38 _ _ _ Shared03.fact186 fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1210 : ZeroDimensionalSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic89 _ _ _ Shared00.fact338 Shared00.fact337 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1211 : PrespectralSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic38 _ _ _ fact1210 fact850 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1212 : PrespectralSpace (sp64) :=
  propLogic38 _ _ _ Shared03.fact991 fact1211 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1213 : ¬(TopologyByExample.CoherentSpace (sp64)) :=
  have _h2602 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2603 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic61 _ _ _ _ _ Shared03.fact173 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1214 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h2606 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2607 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact998 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1215 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2610 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2611 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic58 _ _ _ Shared00.fact443 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1216 : ¬(Finite (sp64)) :=
  have _h2614 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2615 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact1001 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1217 : ¬(Countable (sp64)) :=
  have _h2618 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2619 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic59 _ _ _ fact1003 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1218 : ¬(FirstCountableTopology (sp64)) :=
  have _h2622 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  propLogic22 _ _ fact864 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1219 : ¬(SecondCountableTopology (sp64)) :=
  have _h2625 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  propLogic22 _ _ fact866 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1220 : BaireSpace (sp64) :=
  have _h2628 : Nonempty TopologyByExample.PosetTwoZeros := condition43
  have _h2629 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition835
  propLogic56 _ _ _ _ _ _ _ Shared03.fact980 fact850 fact868 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1221 : T0Space (sp64) :=
  propLogic38 _ _ _ Shared03.fact239 fact870 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (OnePoint TopologyByExample.OmegaOne)))
private theorem fact1222 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1223 : ¬(T1Space (sp32)) :=
  propLogic12 _ _ _ Shared02.fact787 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1224 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact430 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1225 : ¬(T2Space (sp32)) :=
  propLogic12 _ _ _ Shared00.fact441 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1226 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic15 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1227 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic15 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1228 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic15 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1229 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1230 : TopologyByExample.BSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact990 fact463 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1231 : CompactSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact178 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1232 : PrespectralSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact991 fact473 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1233 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic12 _ _ _ Shared03.fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1234 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic12 _ _ _ Shared00.fact443 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1235 : ¬(Finite (sp32)) :=
  propLogic12 _ _ _ Shared00.fact427 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1236 : ¬(Countable (sp32)) :=
  propLogic15 _ _ _ fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1237 : BaireSpace (sp32) :=
  propLogic19 _ _ _ Shared03.fact980 fact1031 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (sp54)))
private theorem fact1238 : ¬(T1Space (sp37)) :=
  propLogic59 _ _ _ Shared03.fact63 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact48 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1240 : ¬(T2Space (sp37)) :=
  propLogic59 _ _ _ Shared03.fact64 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1241 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic63 _ _ _ Shared03.fact395 Shared03.fact36 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact51 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic59 _ _ _ Shared03.fact66 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1244 : ¬(Finite (sp37)) :=
  propLogic59 _ _ _ Shared03.fact45 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))
private theorem fact1245 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ fact764 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1246 : Nonempty (sp37) := by
  have h2683 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h2683
  have h2682 : Nonempty (sp37) := inferInstance
  exact h2682
private theorem fact1247 : ¬(T1Space (sp19)) :=
  have _h2684 : Nonempty (sp37) := condition1246
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2687 : Nonempty (sp37) := condition1246
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact1249 : ¬(T2Space (sp19)) :=
  have _h2690 : Nonempty (sp37) := condition1246
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact1250 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic16 _ _ fact769 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ fact771 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ fact773 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ fact775 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact1254 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic20 _ _ fact777 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact779 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact781 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact1257 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic16 _ _ fact783 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact1258 : CompactSpace (sp19) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact1259 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic16 _ _ fact787 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact1260 : ¬(PrespectralSpace (sp19)) :=
  propLogic16 _ _ fact789 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic20 _ _ fact1241 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact1242 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2719 : Nonempty (sp37) := condition1246
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1264 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact1244 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact1265 : ¬(Countable (sp19)) :=
  propLogic16 _ _ fact795 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact1266 : ¬(FirstCountableTopology (sp19)) :=
  propLogic16 _ _ fact797 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact1267 : ¬(SecondCountableTopology (sp19)) :=
  propLogic16 _ _ fact799 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact1268 : BaireSpace (sp19) :=
  propLogic20 _ _ fact801 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact1269 : T0Space (sp19) :=
  propLogic20 _ _ fact803 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact1270 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1271 : ¬(T1Space (sp10)) :=
  have _h2736 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1272 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2739 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1273 : ¬(T2Space (sp10)) :=
  have _h2742 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1274 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic16 _ _ fact295 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1275 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic16 _ _ fact297 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1276 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic16 _ _ fact299 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1277 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1278 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic25 _ _ _ fact302 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1279 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic16 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1280 : TopologyByExample.CSpace (sp10) :=
  propLogic20 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1281 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic20 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1282 : ¬(CompactSpace (sp10)) :=
  propLogic16 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1283 : LocallyCompactSpace (sp10) :=
  propLogic20 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1284 : ¬(PrespectralSpace (sp10)) :=
  propLogic16 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1285 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic20 _ _ fact311 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic16 _ _ fact312 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1287 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2771 : Nonempty (sp30) := condition348
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1288 : ¬(Finite (sp10)) :=
  propLogic16 _ _ fact316 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1289 : ¬(Countable (sp10)) :=
  propLogic16 _ _ fact318 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1290 : ¬(FirstCountableTopology (sp10)) :=
  propLogic16 _ _ fact319 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1291 : ¬(SecondCountableTopology (sp10)) :=
  propLogic16 _ _ fact320 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1292 : BaireSpace (sp10) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1293 : T0Space (sp10) :=
  propLogic20 _ _ fact322 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact843 («conditional_rule.sum-t-d» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1295 : ¬(T1Space (sp18)) :=
  propLogic58 _ _ _ Shared00.fact845 («conditional_rule.sum-t1» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact837 («conditional_rule.sum-kc-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1297 : ¬(T2Space (sp18)) :=
  propLogic58 _ _ _ Shared00.fact847 («conditional_rule.sum-t2» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1298 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact648 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1299 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic59 _ _ _ fact1298 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1300 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1301 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic59 _ _ _ fact1300 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1302 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1303 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic59 _ _ _ fact1302 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1304 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic58 _ _ _ Shared00.fact812 («conditional_rule.sum-alexandrov» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1305 : TopologyByExample.ScottTopologySpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact409 Shared03.fact1012 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1306 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact841 fact1305 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1307 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact815 («conditional_rule.sum-b-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1308 : TopologyByExample.CSpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact402 Shared01.fact267 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1309 : TopologyByExample.CSpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact823 fact1308 («conditional_rule.sum-c-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1310 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic63 _ _ _ fact18 Shared03.fact995 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1311 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact830 fact1310 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1312 : ¬(CompactSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact827 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1313 : LocallyCompactSpace (sp58) :=
  propLogic63 _ _ _ fact17 Shared03.fact994 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1314 : LocallyCompactSpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact838 fact1313 («conditional_rule.sum-locally-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1315 : ¬(PrespectralSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact828 («conditional_rule.sum-compact-open-basis» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1316 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact404 Shared01.fact269 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1317 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact826 fact1316 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1318 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact839 («conditional_rule.sum-noetherian» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1319 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic58 _ _ _ Shared00.fact849 («conditional_rule.sum-zero-dimensional» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1320 : ¬(Finite (sp18)) :=
  propLogic58 _ _ _ Shared00.fact832 («conditional_rule.sum-finite» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1321 : ¬(Countable (sp18)) :=
  propLogic58 _ _ _ Shared00.fact831 («conditional_rule.sum-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1322 : ¬(FirstCountableTopology (sp58)) :=
  propLogic58 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1323 : ¬(FirstCountableTopology (sp18)) :=
  propLogic59 _ _ _ fact1322 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1324 : ¬(SecondCountableTopology (sp18)) :=
  propLogic58 _ _ _ Shared00.fact842 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1325 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic18 _ _ _ fact17 Shared02.fact417 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1326 : BaireSpace (sp58) :=
  propLogic63 _ _ _ fact1325 Shared03.fact644 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1327 : BaireSpace (sp18) :=
  propLogic63 _ _ _ Shared00.fact822 fact1326 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1328 : T0Space (sp58) :=
  propLogic63 _ _ _ Shared02.fact413 Shared03.fact657 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1329 : T0Space (sp18) :=
  propLogic63 _ _ _ Shared00.fact844 fact1328 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := (sp58)))
private theorem fact1330 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic59 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1331 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic15 _ _ _ fact1330 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1332 : ¬(T1Space (sp56)) :=
  propLogic59 _ _ _ Shared02.fact414 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1333 : ¬(T1Space (sp42)) :=
  propLogic15 _ _ _ fact1332 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1334 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic59 _ _ _ Shared02.fact408 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic15 _ _ _ fact1334 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1336 : ¬(T2Space (sp56)) :=
  propLogic59 _ _ _ Shared02.fact415 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1337 : ¬(T2Space (sp42)) :=
  propLogic15 _ _ _ fact1336 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1338 : TopologyByExample.DSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact717 Shared02.fact406 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1339 : TopologyByExample.DSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact287 fact1338 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1340 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact719 Shared02.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1341 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact296 fact1340 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1342 : TopologyByExample.SoberSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact718 Shared02.fact411 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1343 : TopologyByExample.SoberSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact293 fact1342 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1344 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1345 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic15 _ _ _ fact1344 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1346 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact1154 Shared02.fact409 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1347 : TopologyByExample.ScottTopologySpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact291 fact1346 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic58 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1349 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic15 _ _ _ fact1348 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1350 : TopologyByExample.CSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact715 Shared02.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1351 : TopologyByExample.CSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact273 fact1350 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1352 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact733 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1353 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact284 fact1352 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1354 : ¬(CompactSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1355 : LocallyCompactSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact716 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1356 : LocallyCompactSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact283 fact1355 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1357 : ¬(PrespectralSpace (sp56)) :=
  propLogic58 _ _ _ Shared01.fact710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1358 : ¬(PrespectralSpace (sp42)) :=
  propLogic15 _ _ _ fact1357 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1359 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact1149 Shared02.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1360 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact277 fact1359 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic59 _ _ _ Shared02.fact418 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic15 _ _ _ fact1362 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1364 : ¬(Finite (sp42)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1365 : ¬(Countable (sp42)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1366 : ¬(FirstCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1367 : ¬(FirstCountableTopology (sp42)) :=
  propLogic15 _ _ _ fact1366 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1368 : ¬(SecondCountableTopology (sp42)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1369 : BaireSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact1148 fact1325 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1370 : BaireSpace (sp42) :=
  propLogic19 _ _ _ Shared03.fact272 fact1369 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1371 : T0Space (sp56) :=
  propLogic63 _ _ _ Shared01.fact703 Shared02.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1372 : T0Space (sp42) :=
  propLogic19 _ _ _ Shared03.fact294 fact1371 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp56)))
private theorem fact1373 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1374 : ¬(T1Space (sp28)) :=
  propLogic15 _ _ _ fact288 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1375 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic15 _ _ _ fact290 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1376 : ¬(T2Space (sp28)) :=
  propLogic15 _ _ _ fact292 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1377 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic15 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic15 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1379 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic15 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1380 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1381 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1382 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1383 : TopologyByExample.CSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact715 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1384 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact733 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1385 : CompactSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact728 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1386 : LocallyCompactSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact716 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1387 : ¬(PrespectralSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1388 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact1149 fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1389 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic12 _ _ _ Shared01.fact1153 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1390 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic15 _ _ _ fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1391 : ¬(Finite (sp28)) :=
  propLogic15 _ _ _ fact315 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1392 : ¬(Countable (sp28)) :=
  propLogic15 _ _ _ fact317 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1393 : ¬(FirstCountableTopology (sp28)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1394 : ¬(SecondCountableTopology (sp28)) :=
  propLogic15 _ _ _ fact36 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1395 : BaireSpace (sp28) :=
  propLogic19 _ _ _ Shared01.fact1148 fact1031 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1396 : T0Space (sp28) :=
  propLogic19 _ _ _ Shared01.fact703 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp54)))
private theorem fact1397 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic58 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1398 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic15 _ _ _ fact1397 («conditional_rule.sum-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1399 : ¬(T1Space (sp58)) :=
  propLogic59 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1400 : ¬(T1Space (sp33)) :=
  propLogic15 _ _ _ fact1399 («conditional_rule.sum-t1» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1401 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact1006 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic15 _ _ _ fact1401 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1403 : ¬(T2Space (sp58)) :=
  propLogic59 _ _ _ Shared03.fact1025 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1404 : ¬(T2Space (sp33)) :=
  propLogic15 _ _ _ fact1403 («conditional_rule.sum-t2» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1405 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic15 _ _ _ fact1298 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic15 _ _ _ fact1300 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic15 _ _ _ fact1302 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic58 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1409 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic15 _ _ _ fact1408 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1410 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact1154 fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1411 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic12 _ _ _ Shared01.fact711 («conditional_rule.sum-b-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1412 : TopologyByExample.CSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact715 fact1308 («conditional_rule.sum-c-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1413 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact733 fact1310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1414 : CompactSpace (sp58) :=
  propLogic63 _ _ _ fact274 Shared01.fact270 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1415 : CompactSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact728 fact1414 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1416 : LocallyCompactSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact716 fact1313 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1417 : ¬(PrespectralSpace (sp33)) :=
  propLogic12 _ _ _ Shared01.fact710 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1418 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact1149 fact1316 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1419 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic12 _ _ _ Shared01.fact1153 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1420 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic59 _ _ _ Shared03.fact1029 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1421 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic15 _ _ _ fact1420 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1422 : ¬(Finite (sp58)) :=
  propLogic59 _ _ _ Shared03.fact1001 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1423 : ¬(Finite (sp33)) :=
  propLogic15 _ _ _ fact1422 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1424 : ¬(Countable (sp58)) :=
  propLogic58 _ _ _ Shared02.fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1425 : ¬(Countable (sp33)) :=
  propLogic15 _ _ _ fact1424 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1426 : ¬(FirstCountableTopology (sp33)) :=
  propLogic15 _ _ _ fact1322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1427 : ¬(SecondCountableTopology (sp58)) :=
  propLogic58 _ _ _ Shared02.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1428 : ¬(SecondCountableTopology (sp33)) :=
  propLogic15 _ _ _ fact1427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1429 : BaireSpace (sp33) :=
  propLogic19 _ _ _ Shared01.fact1148 fact1326 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1430 : T0Space (sp33) :=
  propLogic19 _ _ _ Shared01.fact703 fact1328 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (sp58)))
private theorem fact1431 : CompactSpace (sp56) :=
  propLogic63 _ _ _ Shared01.fact728 fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic58 _ _ _ Shared01.fact1153 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1433 : ¬(Finite (sp56)) :=
  propLogic59 _ _ _ Shared02.fact407 («conditional_rule.sum-finite» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1434 : ¬(Countable (sp56)) :=
  propLogic59 _ _ _ Shared02.fact405 («conditional_rule.sum-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1435 : ¬(SecondCountableTopology (sp56)) :=
  propLogic59 _ _ _ Shared02.fact410 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1436 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1437 : ¬(T1Space (sp39)) :=
  propLogic15 _ _ _ Shared02.fact649 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1438 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact640 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1439 : ¬(T2Space (sp39)) :=
  propLogic15 _ _ _ Shared02.fact651 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1440 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact634 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1441 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact652 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1442 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact644 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1443 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic12 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1444 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1445 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1446 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1447 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic19 _ _ _ Shared00.fact342 Shared02.fact631 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1448 : ¬(CompactSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1449 : LocallyCompactSpace (sp39) :=
  propLogic19 _ _ _ Shared00.fact340 Shared02.fact641 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1450 : PrespectralSpace (sp39) :=
  propLogic19 _ _ _ Shared00.fact341 Shared02.fact629 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1451 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic19 _ _ _ Shared00.fact334 Shared02.fact626 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1452 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic12 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1453 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic15 _ _ _ Shared02.fact659 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1454 : ¬(Finite (sp39)) :=
  propLogic12 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1455 : ¬(Countable (sp39)) :=
  propLogic12 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1456 : ¬(FirstCountableTopology (sp39)) :=
  propLogic15 _ _ _ Shared02.fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1457 : ¬(SecondCountableTopology (sp39)) :=
  propLogic12 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1458 : BaireSpace (sp39) :=
  propLogic19 _ _ _ Shared00.fact332 Shared02.fact623 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1459 : T0Space (sp39) :=
  propLogic19 _ _ _ Shared00.fact353 Shared02.fact648 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
private theorem fact1460 : ¬(TopologyByExample.TDSpace (sp68)) :=
  propLogic21 _ _ _ Shared03.fact705 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1461 : ¬(T1Space (sp68)) :=
  propLogic21 _ _ _ Shared02.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1462 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic21 _ _ _ Shared02.fact802 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1463 : ¬(T2Space (sp68)) :=
  propLogic21 _ _ _ Shared02.fact810 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1464 : TopologyByExample.DSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact346 Shared02.fact702 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact354 Shared02.fact622 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact352 Shared02.fact621 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic14 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic14 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1470 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic14 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1471 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact342 Shared03.fact687 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1472 : ¬(CompactSpace (sp68)) :=
  propLogic14 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1473 : LocallyCompactSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact340 Shared03.fact686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1474 : PrespectralSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact341 Shared03.fact684 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1475 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact334 Shared00.fact734 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1476 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic14 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic21 _ _ _ Shared00.fact744 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1478 : ¬(Finite (sp68)) :=
  propLogic14 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1479 : ¬(Countable (sp68)) :=
  propLogic14 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1480 : ¬(FirstCountableTopology (sp68)) :=
  propLogic21 _ _ _ Shared03.fact668 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1481 : ¬(SecondCountableTopology (sp68)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1482 : BaireSpace (sp68) :=
  propLogic64 _ _ _ Shared00.fact332 Shared00.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1483 : T0Space (sp68) :=
  propLogic64 _ _ _ Shared00.fact353 Shared03.fact707 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1484 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1485 : ¬(T1Space (sp35)) :=
  propLogic15 _ _ _ fact288 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic15 _ _ _ fact290 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1487 : ¬(T2Space (sp35)) :=
  propLogic15 _ _ _ fact292 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1488 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic15 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1489 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic15 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1490 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic15 _ _ _ fact298 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1491 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1492 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1493 : TopologyByExample.BSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact270 fact463 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1494 : TopologyByExample.CSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact273 fact14 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1495 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact284 fact19 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1496 : ¬(CompactSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1497 : LocallyCompactSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact283 fact23 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1498 : PrespectralSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact280 fact473 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1499 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact277 fact310 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1500 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1501 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic15 _ _ _ fact313 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1502 : ¬(Finite (sp35)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1503 : ¬(Countable (sp35)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1504 : ¬(FirstCountableTopology (sp35)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1505 : ¬(SecondCountableTopology (sp35)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1506 : BaireSpace (sp35) :=
  propLogic19 _ _ _ Shared03.fact272 fact1031 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1507 : T0Space (sp35) :=
  propLogic19 _ _ _ Shared03.fact294 fact40 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp54)))
private theorem fact1508 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic15 _ _ _ fact1397 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1509 : ¬(T1Space (sp43)) :=
  propLogic15 _ _ _ fact1399 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1510 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic15 _ _ _ fact1401 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1511 : ¬(T2Space (sp43)) :=
  propLogic15 _ _ _ fact1403 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1512 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic15 _ _ _ fact1298 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1513 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic15 _ _ _ fact1300 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1514 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic15 _ _ _ fact1302 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1515 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic15 _ _ _ fact1408 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1516 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact291 fact1305 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1517 : TopologyByExample.BSpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact401 Shared01.fact265 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : TopologyByExample.BSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact270 fact1517 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1519 : TopologyByExample.CSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact273 fact1308 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1520 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact284 fact1310 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1521 : ¬(CompactSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1522 : LocallyCompactSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact283 fact1313 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1523 : PrespectralSpace (sp58) :=
  propLogic63 _ _ _ fact213 Shared03.fact989 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1524 : PrespectralSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact280 fact1523 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1525 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact277 fact1316 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1526 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic12 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1527 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic15 _ _ _ fact1420 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1528 : ¬(Finite (sp43)) :=
  propLogic12 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1529 : ¬(Countable (sp43)) :=
  propLogic12 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1530 : ¬(FirstCountableTopology (sp43)) :=
  propLogic15 _ _ _ fact1322 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1531 : ¬(SecondCountableTopology (sp43)) :=
  propLogic12 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1532 : BaireSpace (sp43) :=
  propLogic19 _ _ _ Shared03.fact272 fact1326 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1533 : T0Space (sp43) :=
  propLogic19 _ _ _ Shared03.fact294 fact1328 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (sp58)))
private theorem fact1534 : ¬(TopologyByExample.TDSpace (sp67)) :=
  propLogic59 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1535 : ¬(T1Space (sp67)) :=
  propLogic59 _ _ _ Shared02.fact414 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1536 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic59 _ _ _ Shared02.fact408 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1537 : ¬(T2Space (sp67)) :=
  propLogic59 _ _ _ Shared02.fact415 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1538 : TopologyByExample.DSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact287 Shared02.fact406 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1539 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact296 Shared02.fact417 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1540 : TopologyByExample.SoberSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact293 Shared02.fact411 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1541 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1542 : TopologyByExample.ScottTopologySpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact291 Shared02.fact409 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1543 : TopologyByExample.BSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact270 Shared02.fact401 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1544 : TopologyByExample.CSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact273 Shared02.fact402 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1545 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact284 fact18 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1546 : ¬(CompactSpace (sp67)) :=
  propLogic58 _ _ _ Shared03.fact279 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1547 : LocallyCompactSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact283 fact17 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1548 : PrespectralSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact280 fact213 («conditional_rule.sum-compact-open-basis» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1549 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact277 Shared02.fact404 («conditional_rule.sum-coherent» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1550 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic58 _ _ _ Shared03.fact289 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1551 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic59 _ _ _ Shared02.fact418 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1552 : ¬(Finite (sp67)) :=
  propLogic58 _ _ _ Shared03.fact278 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1553 : ¬(Countable (sp67)) :=
  propLogic58 _ _ _ Shared03.fact285 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1554 : ¬(FirstCountableTopology (sp67)) :=
  propLogic59 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1555 : ¬(SecondCountableTopology (sp67)) :=
  propLogic58 _ _ _ Shared03.fact292 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1556 : BaireSpace (sp67) :=
  propLogic63 _ _ _ Shared03.fact272 fact1325 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1557 : T0Space (sp67) :=
  propLogic63 _ _ _ Shared03.fact294 Shared02.fact413 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1558 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1559 : ¬(T1Space (sp14)) :=
  propLogic12 _ _ _ Shared01.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1560 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1561 : ¬(T2Space (sp14)) :=
  propLogic12 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1562 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic15 _ _ _ fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1563 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic15 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1564 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic15 _ _ _ fact298 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1565 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ _ fact300 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1566 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ _ fact10 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1567 : TopologyByExample.BSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact75 fact463 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1568 : TopologyByExample.CSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact85 fact14 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1569 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact98 fact19 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1570 : CompactSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact89 fact545 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1571 : LocallyCompactSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact114 fact23 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1572 : PrespectralSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact93 fact473 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1573 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact86 fact310 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1575 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic12 _ _ _ Shared01.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1576 : ¬(Finite (sp14)) :=
  propLogic12 _ _ _ Shared01.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1577 : ¬(Countable (sp14)) :=
  propLogic12 _ _ _ Shared01.fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1578 : ¬(FirstCountableTopology (sp14)) :=
  propLogic15 _ _ _ fact33 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1579 : ¬(SecondCountableTopology (sp14)) :=
  propLogic12 _ _ _ Shared01.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1580 : BaireSpace (sp14) :=
  propLogic19 _ _ _ Shared01.fact82 fact1031 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1581 : T0Space (sp14) :=
  propLogic19 _ _ _ Shared01.fact132 fact40 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp54)))
private theorem fact1582 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic15 _ _ _ fact1397 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1583 : ¬(T1Space (sp20)) :=
  propLogic12 _ _ _ Shared01.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1584 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1585 : ¬(T2Space (sp20)) :=
  propLogic12 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1586 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic15 _ _ _ fact1298 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic15 _ _ _ fact1300 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1588 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic15 _ _ _ fact1302 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1589 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ _ fact1408 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1590 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact118 fact1305 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1591 : TopologyByExample.BSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact75 fact1517 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1592 : TopologyByExample.CSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact85 fact1308 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1593 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact98 fact1310 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1594 : CompactSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact89 fact1414 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1595 : LocallyCompactSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact114 fact1313 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1596 : PrespectralSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact93 fact1523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1597 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact86 fact1316 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1598 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1599 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic12 _ _ _ Shared01.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1600 : ¬(Finite (sp20)) :=
  propLogic12 _ _ _ Shared01.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1601 : ¬(Countable (sp20)) :=
  propLogic12 _ _ _ Shared01.fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1602 : ¬(FirstCountableTopology (sp20)) :=
  propLogic15 _ _ _ fact1322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1603 : ¬(SecondCountableTopology (sp20)) :=
  propLogic12 _ _ _ Shared01.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1604 : BaireSpace (sp20) :=
  propLogic19 _ _ _ Shared01.fact82 fact1326 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1605 : T0Space (sp20) :=
  propLogic19 _ _ _ Shared01.fact132 fact1328 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (sp58)))
private theorem fact1606 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic59 _ _ _ Shared02.fact412 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1607 : ¬(T1Space (sp46)) :=
  propLogic58 _ _ _ Shared01.fact133 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1608 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic58 _ _ _ Shared01.fact113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1609 : ¬(T2Space (sp46)) :=
  propLogic58 _ _ _ Shared01.fact135 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1610 : TopologyByExample.DSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact101 Shared02.fact406 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1611 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact139 Shared02.fact417 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1612 : TopologyByExample.SoberSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact125 Shared02.fact411 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1613 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic59 _ _ _ Shared02.fact400 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1614 : TopologyByExample.ScottTopologySpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact118 Shared02.fact409 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1615 : TopologyByExample.BSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact75 Shared02.fact401 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1616 : TopologyByExample.CSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact85 Shared02.fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1617 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact98 fact18 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1618 : CompactSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact89 fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1619 : LocallyCompactSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact114 fact17 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1620 : PrespectralSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact93 fact213 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact86 Shared02.fact404 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic58 _ _ _ Shared01.fact102 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1623 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic58 _ _ _ Shared01.fact146 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1624 : ¬(Finite (sp46)) :=
  propLogic58 _ _ _ Shared01.fact103 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1625 : ¬(Countable (sp46)) :=
  propLogic58 _ _ _ Shared01.fact100 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1626 : ¬(FirstCountableTopology (sp46)) :=
  propLogic59 _ _ _ Shared02.fact399 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1627 : ¬(SecondCountableTopology (sp46)) :=
  propLogic58 _ _ _ Shared01.fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1628 : BaireSpace (sp46) :=
  propLogic63 _ _ _ Shared01.fact82 fact1325 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1629 : T0Space (sp46) :=
  propLogic63 _ _ _ Shared01.fact132 Shared02.fact413 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
private theorem fact1630 : TopologicalSpace.NoetherianSpace (sp58) :=
  propLogic63 _ _ _ Shared02.fact403 Shared03.fact988 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1631 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic59 _ _ _ Shared03.fact235 («conditional_rule.sum-t-d» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1632 : ¬(T1Space (sp49)) :=
  propLogic59 _ _ _ Shared00.fact700 («conditional_rule.sum-t1» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1633 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic59 _ _ _ Shared00.fact692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1634 : ¬(T2Space (sp49)) :=
  propLogic59 _ _ _ Shared00.fact701 («conditional_rule.sum-t2» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1635 : TopologyByExample.DSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact346 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1636 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact354 Shared00.fact702 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1637 : TopologyByExample.SoberSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact352 Shared00.fact697 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1638 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic58 _ _ _ Shared00.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1639 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact350 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1640 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1641 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1642 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact342 Shared03.fact188 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1643 : ¬(CompactSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact335 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1644 : LocallyCompactSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact340 Shared03.fact215 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1645 : PrespectralSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact341 Shared03.fact1042 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1646 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic59 _ _ _ Shared03.fact175 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1647 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic58 _ _ _ Shared00.fact349 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1648 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic59 _ _ _ Shared00.fact703 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1649 : ¬(Finite (sp49)) :=
  propLogic58 _ _ _ Shared00.fact347 («conditional_rule.sum-finite» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1650 : ¬(Countable (sp49)) :=
  propLogic58 _ _ _ Shared00.fact345 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1651 : FirstCountableTopology (sp49) :=
  propLogic63 _ _ _ Shared00.fact348 Shared03.fact1047 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1652 : ¬(SecondCountableTopology (sp49)) :=
  propLogic58 _ _ _ Shared00.fact351 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1653 : BaireSpace (sp49) :=
  propLogic63 _ _ _ Shared00.fact332 Shared00.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1654 : T0Space (sp49) :=
  propLogic63 _ _ _ Shared00.fact353 Shared03.fact240 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOne)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1655 : TopologyByExample.TDSpace (sp69) :=
  propLogic42 _ _ Shared00.fact328 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OmegaOne)))
private theorem fact1656 : ¬(T1Space (sp69)) :=
  have _h3510 : Nonempty TopologyByExample.OmegaOne := condition641
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.OmegaOne)))
private theorem fact1657 : ¬(TopologyByExample.KCSpace (sp69)) :=
  have _h3513 : Nonempty TopologyByExample.OmegaOne := condition641
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1658 : ¬(T2Space (sp69)) :=
  have _h3516 : Nonempty TopologyByExample.OmegaOne := condition641
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.OmegaOne)))
private theorem fact1659 : TopologyByExample.DSpace (sp69) :=
  propLogic42 _ _ Shared00.fact346 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1660 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic42 _ _ Shared00.fact354 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OmegaOne)))
private theorem fact1661 : TopologyByExample.SoberSpace (sp69) :=
  propLogic42 _ _ Shared00.fact352 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OmegaOne)))
private theorem fact1662 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic22 _ _ Shared00.fact327 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OmegaOne)))
private theorem fact1663 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic98 _ _ _ Shared00.fact350 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OmegaOne)))
private theorem fact1664 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic46 _ _ Shared00.fact330 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1665 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic46 _ _ Shared00.fact329 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OmegaOne)))
private theorem fact1666 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic42 _ _ Shared00.fact342 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1667 : ¬(CompactSpace (sp69)) :=
  propLogic46 _ _ Shared00.fact335 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1668 : LocallyCompactSpace (sp69) :=
  propLogic42 _ _ Shared00.fact340 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OmegaOne)))
private theorem fact1669 : PrespectralSpace (sp69) :=
  propLogic42 _ _ Shared00.fact341 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OmegaOne)))
private theorem fact1670 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic42 _ _ Shared00.fact334 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OmegaOne)))
private theorem fact1671 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic46 _ _ Shared00.fact349 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OmegaOne)))
private theorem fact1672 : ¬(ZeroDimensionalSpace (sp69)) :=
  have _h3545 : Nonempty TopologyByExample.OmegaOne := condition641
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
private theorem fact1673 : ¬(Finite (sp69)) :=
  propLogic46 _ _ Shared00.fact347 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OmegaOne)))
private theorem fact1674 : ¬(Countable (sp69)) :=
  propLogic46 _ _ Shared00.fact345 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1675 : FirstCountableTopology (sp69) :=
  propLogic42 _ _ Shared00.fact348 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1676 : ¬(SecondCountableTopology (sp69)) :=
  propLogic46 _ _ Shared00.fact351 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OmegaOne)))
private theorem fact1677 : BaireSpace (sp69) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OmegaOne)))
private theorem fact1678 : T0Space (sp69) :=
  propLogic42 _ _ Shared00.fact353 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OmegaOne)))
private theorem fact1679 : TopologyByExample.TDSpace (sp50) :=
  propLogic20 _ _ fact709 («conditional_rule.closed-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1680 : Nonempty (sp65) := by
  have h3563 : Nonempty (CofiniteTopology ℕ) := condition670
  let : Nonempty (CofiniteTopology ℕ) := h3563
  have h3564 : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := condition671
  let : Nonempty TopologyByExample.OmegaOneTwoCopiesAlexSpace := h3564
  have h3562 : Nonempty (sp65) := inferInstance
  exact h3562
private theorem fact1681 : ¬(T1Space (sp50)) :=
  have _h3565 : Nonempty (sp65) := condition1680
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1682 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3568 : Nonempty (sp65) := condition1680
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1683 : ¬(T2Space (sp50)) :=
  have _h3571 : Nonempty (sp65) := condition1680
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1684 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic16 _ _ fact672 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1685 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic16 _ _ fact674 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1686 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic16 _ _ fact676 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1687 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic13 _ _ fact713 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1688 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic25 _ _ _ fact679 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1689 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic16 _ _ fact681 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1690 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic16 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1691 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic20 _ _ fact685 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1692 : CompactSpace (sp50) :=
  propLogic20 _ _ fact687 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1693 : LocallyCompactSpace (sp50) :=
  propLogic20 _ _ fact689 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1694 : PrespectralSpace (sp50) :=
  propLogic20 _ _ fact691 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1695 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic20 _ _ fact694 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1696 : TopologicalSpace.NoetherianSpace (sp50) :=
  propLogic20 _ _ fact693 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1697 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3600 : Nonempty (sp65) := condition1680
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1698 : ¬(Finite (sp50)) :=
  propLogic16 _ _ fact715 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1699 : ¬(Countable (sp50)) :=
  propLogic16 _ _ fact699 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1700 : FirstCountableTopology (sp50) :=
  propLogic20 _ _ fact701 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1701 : ¬(SecondCountableTopology (sp50)) :=
  propLogic16 _ _ fact703 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1702 : BaireSpace (sp50) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1703 : T0Space (sp50) :=
  propLogic20 _ _ fact707 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1704 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic14 _ _ _ Shared03.fact147 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1705 : ¬(T1Space (sp57)) :=
  propLogic14 _ _ _ Shared02.fact1035 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1706 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic14 _ _ _ Shared02.fact1025 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1707 : ¬(T2Space (sp57)) :=
  propLogic14 _ _ _ Shared02.fact1037 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1708 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact401 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1709 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact408 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1710 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact409 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1711 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic14 _ _ _ Shared03.fact516 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1712 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic64 _ _ _ Shared02.fact1029 Shared03.fact405 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1713 : TopologyByExample.BSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact102 Shared03.fact391 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1714 : TopologyByExample.CSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact103 Shared03.fact393 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1715 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact105 Shared03.fact399 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1716 : CompactSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact92 Shared03.fact396 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1717 : LocallyCompactSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact104 Shared03.fact398 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1718 : PrespectralSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact535 Shared03.fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1719 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared02.fact995 Shared03.fact395 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1720 : TopologicalSpace.NoetherianSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact85 Shared03.fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1721 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic14 _ _ _ Shared02.fact1041 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1722 : ¬(Finite (sp57)) :=
  propLogic14 _ _ _ Shared03.fact958 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1723 : ¬(Countable (sp57)) :=
  propLogic21 _ _ _ Shared03.fact400 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1724 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact550 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1725 : ¬(SecondCountableTopology (sp57)) :=
  propLogic21 _ _ _ Shared03.fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1726 : BaireSpace (sp57) :=
  propLogic64 _ _ _ Shared00.fact287 Shared03.fact392 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
private theorem fact1727 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared03.fact153 Shared03.fact406 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
-- 00000000001101000000000: sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness33 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact12, fact13, fact16, fact21, fact22, fact25, fact26, fact28, fact29, fact30, fact31, fact32, fact35, fact38, fact39⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises33 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (11264 : Nat).testBit i.val) :=
  Core.mk_realises 11264 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact12) (dec_false fact13) (dec_true fact16) (dec_true fact21) (dec_false fact22) (dec_true fact25) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact35) (dec_false fact38) (dec_false fact39)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow33 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11264 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact42, realises33⟩
-- 00000000101101000000000: sum(real-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness34 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact45, fact47, fact49, fact51, fact52, fact53, fact54, fact56, fact60, fact61, fact62, fact64, fact65, fact67, fact68, fact70, fact72, fact74, fact76, fact78, fact80, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises34 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (11520 : Nat).testBit i.val) :=
  Core.mk_realises 11520 (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact56) (dec_true fact60) (dec_false fact61) (dec_true fact62) (dec_true fact64) (dec_false fact65) (dec_true fact67) (dec_false fact68) (dec_false fact70) (dec_false fact72) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact80) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow34 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (11520 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact85, realises34⟩
-- 00000000001111000000000: open-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness41 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) := ⟨fact86, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises41 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (15360 : Nat).testBit i.val) :=
  Core.mk_realises 15360 (dec_false fact86) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_true fact98) (dec_true fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow41 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15360 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact111, realises41⟩
-- 00000000101111000000000: open-extension(sum(real-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness42 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact112, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises42 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (15616 : Nat).testBit i.val) :=
  Core.mk_realises 15616 (dec_false fact112) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_true fact123) (dec_true fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow42 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (15616 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact136, realises42⟩
-- 00000000000101100000000: sum(product(omega-one, cantor-two-origins), product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness43 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises43 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (26624 : Nat).testBit i.val) :=
  Core.mk_realises 26624 (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_true fact150) (dec_true fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow43 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26624 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact160, realises43⟩
-- 00001000000101100000000: sum(product(cofinite-naturals, spec-reals), product(omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (26640 : Nat).testBit i.val) :=
  Core.mk_realises 26640 (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_true fact174) (dec_true fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26640 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) ⊕ ((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact184, realises45⟩
-- 00000000011101100000000: sum(discrete-reals, sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness49 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact186, fact188, fact190, fact192, fact194, fact196, fact198, fact200, fact202, fact205, fact207, fact209, fact210, fact212, fact216, fact218, fact219, fact221, fact222, fact223, fact225, fact226, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises49 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (28160 : Nat).testBit i.val) :=
  Core.mk_realises 28160 (dec_false fact186) (dec_false fact188) (dec_false fact190) (dec_false fact192) (dec_false fact194) (dec_false fact196) (dec_false fact198) (dec_false fact200) (dec_false fact202) (dec_true fact205) (dec_true fact207) (dec_true fact209) (dec_false fact210) (dec_true fact212) (dec_true fact216) (dec_false fact218) (dec_false fact219) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact225) (dec_false fact226) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow49 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28160 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact230, realises49⟩
-- 00000000111101100000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness50 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact232, fact234, fact236, fact238, fact240, fact242, fact244, fact246, fact248, fact250, fact252, fact254, fact255, fact257, fact259, fact261, fact262, fact264, fact265, fact266, fact268, fact269, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises50 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (28416 : Nat).testBit i.val) :=
  Core.mk_realises 28416 (dec_false fact232) (dec_false fact234) (dec_false fact236) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact244) (dec_false fact246) (dec_true fact248) (dec_true fact250) (dec_true fact252) (dec_true fact254) (dec_false fact255) (dec_true fact257) (dec_true fact259) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow50 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (28416 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact273, realises50⟩
-- 00000000011111100000000: sum(product(poset-two-zeros, omega-one-succ-scott), product(closed-ray-omega-one, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness57 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))))) := ⟨fact185, fact187, fact189, fact191, fact193, fact195, fact197, fact199, fact201, fact204, fact206, fact208, fact276, fact211, fact215, fact217, fact277, fact220, fact278, fact279, fact224, fact280, fact227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises57 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (32256 : Nat).testBit i.val) :=
  Core.mk_realises 32256 (dec_false fact185) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact195) (dec_false fact197) (dec_false fact199) (dec_false fact201) (dec_true fact204) (dec_true fact206) (dec_true fact208) (dec_true fact276) (dec_true fact211) (dec_true fact215) (dec_false fact217) (dec_false fact277) (dec_false fact220) (dec_false fact278) (dec_false fact279) (dec_false fact224) (dec_false fact280) (dec_false fact227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow57 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32256 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatUpperSpace))), inferInstance, fact229, realises57⟩
-- 00000000111111100000000: sum(nat-upper-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact231, fact233, fact235, fact237, fact239, fact241, fact243, fact245, fact247, fact249, fact251, fact253, fact281, fact256, fact258, fact260, fact282, fact263, fact283, fact284, fact267, fact285, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (32512 : Nat).testBit i.val) :=
  Core.mk_realises 32512 (dec_false fact231) (dec_false fact233) (dec_false fact235) (dec_false fact237) (dec_false fact239) (dec_false fact241) (dec_false fact243) (dec_false fact245) (dec_true fact247) (dec_true fact249) (dec_true fact251) (dec_true fact253) (dec_true fact281) (dec_true fact256) (dec_true fact258) (dec_false fact260) (dec_false fact282) (dec_false fact263) (dec_false fact283) (dec_false fact284) (dec_false fact267) (dec_false fact285) (dec_false fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact272, realises58⟩
-- 00000000001101010000000: sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness96 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact287, fact289, fact291, fact293, fact295, fact297, fact299, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact311, fact312, fact314, fact316, fact318, fact319, fact320, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises96 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (44032 : Nat).testBit i.val) :=
  Core.mk_realises 44032 (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact295) (dec_false fact297) (dec_false fact299) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_true fact304) (dec_true fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact311) (dec_false fact312) (dec_false fact314) (dec_false fact316) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow96 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact322, realises96⟩
-- 00000000101101010000000: sum(real-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (44288 : Nat).testBit i.val) :=
  Core.mk_realises 44288 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_true fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (44288 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact346, realises97⟩
-- 00000000001111010000000: open-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness104 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact347, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises104 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (48128 : Nat).testBit i.val) :=
  Core.mk_realises 48128 (dec_false fact347) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_true fact358) (dec_true fact359) (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_true fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow104 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact371, realises104⟩
-- 00000000101111010000000: open-extension(sum(real-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact372, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (48384 : Nat).testBit i.val) :=
  Core.mk_realises 48384 (dec_false fact372) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_true fact383) (dec_true fact384) (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (48384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact396, realises105⟩
-- 00000000000101110000000: sum(omega-one, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness106 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises106 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59392 : Nat).testBit i.val) :=
  Core.mk_realises 59392 (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_true fact408) (dec_false fact409) (dec_true fact410) (dec_true fact411) (dec_true fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow106 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact420, realises106⟩
-- 00001000000101110000000: sum(omega-one, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (59408 : Nat).testBit i.val) :=
  Core.mk_realises 59408 (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (59408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact444, realises108⟩
-- 00000000011101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness112 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact446, fact448, fact450, fact452, fact454, fact456, fact458, fact460, fact462, fact465, fact467, fact469, fact470, fact472, fact475, fact477, fact478, fact480, fact481, fact482, fact484, fact485, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises112 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (60928 : Nat).testBit i.val) :=
  Core.mk_realises 60928 (dec_false fact446) (dec_false fact448) (dec_false fact450) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact458) (dec_false fact460) (dec_false fact462) (dec_true fact465) (dec_true fact467) (dec_true fact469) (dec_false fact470) (dec_true fact472) (dec_true fact475) (dec_true fact477) (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_false fact485) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow112 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (60928 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact489, realises112⟩
-- 00000000111101110000000: sum(discrete-reals, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact491, fact493, fact495, fact497, fact499, fact501, fact503, fact505, fact507, fact509, fact511, fact513, fact514, fact516, fact518, fact520, fact521, fact523, fact524, fact525, fact527, fact528, fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (61184 : Nat).testBit i.val) :=
  Core.mk_realises 61184 (dec_false fact491) (dec_false fact493) (dec_false fact495) (dec_false fact497) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact505) (dec_true fact507) (dec_true fact509) (dec_true fact511) (dec_true fact513) (dec_false fact514) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_false fact521) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact527) (dec_false fact528) (dec_false fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (61184 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact532, realises113⟩
-- 00000000011111110000000: sum(either-or, sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness120 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises120 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (65024 : Nat).testBit i.val) :=
  Core.mk_realises 65024 (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_true fact543) (dec_true fact544) (dec_true fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact558, realises120⟩
-- 00000000111111110000000: sum(either-or, sum(nat-upper-alexandrov, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (65280 : Nat).testBit i.val) :=
  Core.mk_realises 65280 (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_true fact567) (dec_true fact568) (dec_true fact569) (dec_true fact570) (dec_true fact572) (dec_true fact573) (dec_true fact574) (dec_true fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (65280 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact583, realises121⟩
-- 00000000011111111000000: sum(nat-upper-alexandrov, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness128 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact445, fact447, fact449, fact451, fact453, fact455, fact457, fact459, fact461, fact464, fact466, fact468, fact546, fact471, fact474, fact476, fact584, fact479, fact585, fact586, fact483, fact587, fact486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises128 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (130560 : Nat).testBit i.val) :=
  Core.mk_realises 130560 (dec_false fact445) (dec_false fact447) (dec_false fact449) (dec_false fact451) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact459) (dec_false fact461) (dec_true fact464) (dec_true fact466) (dec_true fact468) (dec_true fact546) (dec_true fact471) (dec_true fact474) (dec_true fact476) (dec_true fact584) (dec_false fact479) (dec_false fact585) (dec_false fact586) (dec_false fact483) (dec_false fact587) (dec_false fact486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow128 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact488, realises128⟩
-- 00000000111111111000000: sum(nat-upper-alexandrov, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness129 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact490, fact492, fact494, fact496, fact498, fact500, fact502, fact504, fact506, fact508, fact510, fact512, fact571, fact515, fact517, fact519, fact588, fact522, fact589, fact590, fact526, fact591, fact529⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises129 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (130816 : Nat).testBit i.val) :=
  Core.mk_realises 130816 (dec_false fact490) (dec_false fact492) (dec_false fact494) (dec_false fact496) (dec_false fact498) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_true fact506) (dec_true fact508) (dec_true fact510) (dec_true fact512) (dec_true fact571) (dec_true fact515) (dec_true fact517) (dec_true fact519) (dec_true fact588) (dec_false fact522) (dec_false fact589) (dec_false fact590) (dec_false fact526) (dec_false fact591) (dec_false fact529)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow129 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (130816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact531, realises129⟩
-- 00000000000101100000100: sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness243 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises243 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  Core.mk_realises 1075200 (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_true fact603) (dec_false fact604) (dec_true fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_false fact613) (dec_false fact614)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow243 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact615, realises243⟩
-- 10001000000101100000100: sum(omega-one, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness246 : (TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises246 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  Core.mk_realises 1075217 (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_true fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow246 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1075217 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact639, realises246⟩
-- 00000000000111100000100: open-extension(sum(omega-one, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness253 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact640, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises253 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  Core.mk_realises 1079296 (dec_false fact640) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_false fact663) (dec_false fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow253 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1079296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact665, realises253⟩
-- 00000000000111111000100: sum(nat-top-scott, product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness315 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact666, fact667, fact668, fact669, fact673, fact675, fact677, fact678, fact680, fact682, fact684, fact686, fact688, fact690, fact692, fact695, fact696, fact697, fact698, fact700, fact702, fact704, fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises315 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  Core.mk_realises 1177600 (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact673) (dec_false fact675) (dec_false fact677) (dec_false fact678) (dec_false fact680) (dec_false fact682) (dec_false fact684) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_true fact692) (dec_true fact695) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact700) (dec_true fact702) (dec_false fact704) (dec_false fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow315 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact708, realises315⟩
-- 10000000000111111000100: product(cofinite-naturals, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness316 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact709, fact710, fact711, fact712, fact672, fact674, fact676, fact713, fact679, fact681, fact683, fact685, fact687, fact689, fact691, fact694, fact693, fact714, fact715, fact699, fact701, fact703, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises316 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  Core.mk_realises 1177601 (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact672) (dec_false fact674) (dec_false fact676) (dec_false fact713) (dec_false fact679) (dec_false fact681) (dec_false fact683) (dec_true fact685) (dec_true fact687) (dec_true fact689) (dec_true fact691) (dec_true fact694) (dec_true fact693) (dec_false fact714) (dec_false fact715) (dec_false fact699) (dec_true fact701) (dec_false fact703) (dec_false fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow316 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1177601 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact707, realises316⟩
-- 00000000111111111000100: sum(nat-top-scott, sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness320 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) := ⟨fact716, fact717, fact718, fact719, fact721, fact723, fact725, fact726, fact728, fact730, fact732, fact734, fact736, fact738, fact740, fact742, fact744, fact745, fact746, fact748, fact750, fact752, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises320 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  Core.mk_realises 1179392 (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact721) (dec_false fact723) (dec_false fact725) (dec_false fact726) (dec_true fact728) (dec_true fact730) (dec_true fact732) (dec_true fact734) (dec_true fact736) (dec_true fact738) (dec_true fact740) (dec_true fact742) (dec_true fact744) (dec_false fact745) (dec_false fact746) (dec_false fact748) (dec_true fact750) (dec_false fact752) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow320 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179392 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact756, realises320⟩
-- 10000001111111111000100: sum(nat-upper-alexandrov, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness321 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact757, fact758, fact759, fact760, fact720, fact722, fact724, fact761, fact727, fact729, fact731, fact733, fact735, fact737, fact739, fact741, fact743, fact762, fact763, fact747, fact749, fact751, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises321 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  Core.mk_realises 1179521 (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact720) (dec_false fact722) (dec_false fact724) (dec_true fact761) (dec_true fact727) (dec_true fact729) (dec_true fact731) (dec_true fact733) (dec_true fact735) (dec_true fact737) (dec_true fact739) (dec_true fact741) (dec_true fact743) (dec_false fact762) (dec_false fact763) (dec_false fact747) (dec_true fact749) (dec_false fact751) (dec_false fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow321 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1179521 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact755, realises321⟩
-- 00000000100000000000001: sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness510 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact765, fact766, fact767, fact768, fact770, fact772, fact774, fact776, fact778, fact780, fact782, fact784, fact786, fact788, fact790, fact791, fact792, fact793, fact794, fact796, fact798, fact800, fact802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises510 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  Core.mk_realises 4194560 (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact770) (dec_false fact772) (dec_false fact774) (dec_false fact776) (dec_true fact778) (dec_false fact780) (dec_false fact782) (dec_false fact784) (dec_false fact786) (dec_false fact788) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact796) (dec_false fact798) (dec_false fact800) (dec_true fact802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow510 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact804, realises510⟩
-- 00000000100010000000001: open-extension(sum(poset-two-zeros, sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness523 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) := ⟨fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises523 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  Core.mk_realises 4198656 (dec_false fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow523 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4198656 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))), inferInstance, fact829, realises523⟩
-- 11001110000101000000001: product(line-two-origins, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness533 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact832, fact833, fact836, fact837, fact839, fact842, fact841, fact843, fact844, fact845, fact846, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact865, fact867, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises533 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  Core.mk_realises 4204659 (dec_true fact832) (dec_true fact833) (dec_false fact836) (dec_false fact837) (dec_true fact839) (dec_true fact842) (dec_true fact841) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact852) (dec_false fact853) (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact865) (dec_false fact867) (dec_true fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow533 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204659 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact871, realises533⟩
-- 00000000001101000000001: closed-extension(sum(real-scott, sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness536 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) := ⟨fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises536 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  Core.mk_realises 4205568 (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_true fact883) (dec_false fact884) (dec_true fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow536 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205568 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))), inferInstance, fact895, realises536⟩
-- 00000000101101000000001: sum(sum(discrete-reals, unit-interval-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness537 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact896, fact897, fact898, fact899, fact901, fact903, fact905, fact906, fact908, fact909, fact911, fact913, fact914, fact916, fact917, fact919, fact920, fact921, fact922, fact923, fact925, fact926, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises537 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  Core.mk_realises 4205824 (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact901) (dec_false fact903) (dec_false fact905) (dec_false fact906) (dec_true fact908) (dec_false fact909) (dec_true fact911) (dec_true fact913) (dec_false fact914) (dec_true fact916) (dec_false fact917) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact925) (dec_false fact926) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow537 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205824 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact931, realises537⟩
-- 00001110101101000000001: sum(discrete-reals, sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness538 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact933, fact935, fact937, fact939, fact941, fact945, fact947, fact949, fact951, fact953, fact955, fact957, fact958, fact960, fact962, fact964, fact965, fact967, fact968, fact969, fact971, fact972, fact974⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises538 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  Core.mk_realises 4205936 (dec_false fact933) (dec_false fact935) (dec_false fact937) (dec_false fact939) (dec_true fact941) (dec_true fact945) (dec_true fact947) (dec_false fact949) (dec_true fact951) (dec_false fact953) (dec_true fact955) (dec_true fact957) (dec_false fact958) (dec_true fact960) (dec_false fact962) (dec_false fact964) (dec_false fact965) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact971) (dec_false fact972) (dec_true fact974)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow538 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4205936 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact976, realises538⟩
-- 11001110000111000000001: product(telophase, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness546 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (T1Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact977, fact978, fact980, fact981, fact982, fact984, fact983, fact986, fact988, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact999, fact1000, fact1002, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises546 : Core.studyRow ((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  Core.mk_realises 4208755 (dec_true fact977) (dec_true fact978) (dec_false fact980) (dec_false fact981) (dec_true fact982) (dec_true fact984) (dec_true fact983) (dec_false fact986) (dec_false fact988) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_true fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact999) (dec_false fact1000) (dec_false fact1002) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow546 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208755 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact1008, realises546⟩
-- 00000000001111000000001: sum(product(poset-two-zeros, unit-interval-scott), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness549 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1032⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises549 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  Core.mk_realises 4209664 (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1032)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow549 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209664 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1033, realises549⟩
-- 00000000101111000000001: sum(unit-interval-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness550 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1035, fact1037, fact1039, fact1041, fact1042, fact1043, fact1044, fact1046, fact1047, fact1048, fact1049, fact1050, fact1052, fact1053, fact1054, fact1055, fact1057, fact1059, fact1061, fact1063, fact1064, fact1066, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises550 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  Core.mk_realises 4209920 (dec_false fact1035) (dec_false fact1037) (dec_false fact1039) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_true fact1049) (dec_true fact1050) (dec_true fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1057) (dec_false fact1059) (dec_false fact1061) (dec_false fact1063) (dec_false fact1064) (dec_false fact1066) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow550 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4209920 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1068, realises550⟩
-- 00001110101111000000001: sum(unit-interval-scott, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness551 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact932, fact934, fact936, fact938, fact940, fact944, fact946, fact948, fact950, fact952, fact954, fact956, fact1069, fact959, fact961, fact963, fact1070, fact966, fact1071, fact1072, fact970, fact1073, fact973⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises551 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  Core.mk_realises 4210032 (dec_false fact932) (dec_false fact934) (dec_false fact936) (dec_false fact938) (dec_true fact940) (dec_true fact944) (dec_true fact946) (dec_false fact948) (dec_true fact950) (dec_false fact952) (dec_true fact954) (dec_true fact956) (dec_true fact1069) (dec_true fact959) (dec_false fact961) (dec_false fact963) (dec_false fact1070) (dec_false fact966) (dec_false fact1071) (dec_false fact1072) (dec_false fact970) (dec_false fact1073) (dec_true fact973)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow551 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4210032 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact975, realises551⟩
-- 00000000000101100000001: sum(product(omega-one, cantor-two-origins), product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness552 : (¬(TopologyByExample.TDSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises552 : Core.studyRow (((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  Core.mk_realises 4220928 (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow552 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1097, realises552⟩
-- 00001110000101100000001: sum(omega-one, product(poset-two-zeros, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness557 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises557 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  Core.mk_realises 4221040 (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_true fact1103) (dec_true fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_true fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow557 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221040 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1121, realises557⟩
-- 00000000011101100000001: sum(product(poset-two-zeros, discrete-reals), product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness562 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises562 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  Core.mk_realises 4222464 (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow562 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222464 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1145, realises562⟩
-- 00000000111101100000001: sum(discrete-reals, sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness563 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1156, fact1157, fact1158, fact1159, fact1160, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises563 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  Core.mk_realises 4222720 (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_true fact1154) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160) (dec_true fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow563 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222720 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1171, realises563⟩
-- 00001110111101100000001: sum(discrete-reals, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness564 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises564 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  Core.mk_realises 4222832 (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_true fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow564 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4222832 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1195, realises564⟩
-- 10001110000111100000001: product(poset-two-zeros, omega-one-plus-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness571 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1202, fact1201, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises571 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)) = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  Core.mk_realises 4225137 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_true fact1202) (dec_true fact1201) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow571 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225137 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (OnePoint TopologyByExample.OmegaOne)), inferInstance, fact1221, realises571⟩
-- 00000000011111100000001: sum(poset-two-zeros, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness575 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact11, fact1230, fact15, fact20, fact1231, fact24, fact1232, fact27, fact1233, fact1234, fact1235, fact1236, fact34, fact37, fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises575 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  Core.mk_realises 4226560 (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact11) (dec_true fact1230) (dec_true fact15) (dec_true fact20) (dec_true fact1231) (dec_true fact24) (dec_true fact1232) (dec_false fact27) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_false fact34) (dec_false fact37) (dec_true fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow575 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact41, realises575⟩
-- 00000000111111100000001: sum(nat-two-tops-alexandrov, product(poset-two-zeros, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness576 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1034, fact1036, fact1038, fact1040, fact900, fact902, fact904, fact1045, fact907, fact1155, fact910, fact912, fact1051, fact915, fact1161, fact918, fact1056, fact1058, fact1060, fact1062, fact924, fact1065, fact928⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises576 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  Core.mk_realises 4226816 (dec_false fact1034) (dec_false fact1036) (dec_false fact1038) (dec_false fact1040) (dec_false fact900) (dec_false fact902) (dec_false fact904) (dec_false fact1045) (dec_true fact907) (dec_true fact1155) (dec_true fact910) (dec_true fact912) (dec_true fact1051) (dec_true fact915) (dec_true fact1161) (dec_false fact918) (dec_false fact1056) (dec_false fact1058) (dec_false fact1060) (dec_false fact1062) (dec_false fact924) (dec_false fact1065) (dec_true fact928)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow576 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact930, realises576⟩
-- 00001110111111100000001: product(poset-two-zeros, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness577 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact44, fact46, fact48, fact50, fact58, fact943, fact942, fact55, fact59, fact203, fact57, fact63, fact275, fact66, fact214, fact69, fact71, fact73, fact75, fact77, fact79, fact81, fact927⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises577 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  Core.mk_realises 4226928 (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact50) (dec_true fact58) (dec_true fact943) (dec_true fact942) (dec_false fact55) (dec_true fact59) (dec_true fact203) (dec_true fact57) (dec_true fact63) (dec_true fact275) (dec_true fact66) (dec_true fact214) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact75) (dec_false fact77) (dec_false fact79) (dec_false fact81) (dec_true fact927)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow577 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4226928 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact84, realises577⟩
-- 00000000100000010000001: sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness592 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact764, fact1238, fact1239, fact1240, fact769, fact771, fact773, fact775, fact777, fact779, fact781, fact783, fact785, fact787, fact789, fact1241, fact1242, fact1243, fact1244, fact795, fact797, fact799, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises592 : Core.studyRow ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  Core.mk_realises 4227328 (dec_false fact764) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact769) (dec_false fact771) (dec_false fact773) (dec_false fact775) (dec_true fact777) (dec_false fact779) (dec_false fact781) (dec_false fact783) (dec_false fact785) (dec_false fact787) (dec_false fact789) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact795) (dec_false fact797) (dec_false fact799) (dec_true fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow592 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4227328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact803, realises592⟩
-- 00000000100010010000001: open-extension(sum(omega-one-two-copies-alexandrov, closed-extension(johnstone-dcpo)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness606 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨fact1245, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises606 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))) = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  Core.mk_realises 4231424 (dec_false fact1245) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow606 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4231424 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)))), inferInstance, fact1269, realises606⟩
-- 00000000001101010000001: closed-extension(sum(real-scott, product(closed-ray-omega-one, omega-one-succ-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness619 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) := ⟨fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises619 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  Core.mk_realises 4238336 (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow619 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))), inferInstance, fact1293, realises619⟩
-- 00000000101101010000001: sum(sum(discrete-reals, unit-interval-scott), sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness620 : (¬(TopologyByExample.TDSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1299, fact1301, fact1303, fact1304, fact1306, fact1307, fact1309, fact1311, fact1312, fact1314, fact1315, fact1317, fact1318, fact1319, fact1320, fact1321, fact1323, fact1324, fact1327⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises620 : Core.studyRow (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  Core.mk_realises 4238592 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1299) (dec_false fact1301) (dec_false fact1303) (dec_false fact1304) (dec_true fact1306) (dec_false fact1307) (dec_true fact1309) (dec_true fact1311) (dec_false fact1312) (dec_true fact1314) (dec_false fact1315) (dec_true fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1323) (dec_false fact1324) (dec_true fact1327)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow620 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238592 : Nat).testBit i.val) :=
  ⟨(((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1329, realises620⟩
-- 00001110101101010000001: sum(discrete-reals, sum(unit-interval-scott, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness621 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1331, fact1333, fact1335, fact1337, fact1339, fact1341, fact1343, fact1345, fact1347, fact1349, fact1351, fact1353, fact1354, fact1356, fact1358, fact1360, fact1361, fact1363, fact1364, fact1365, fact1367, fact1368, fact1370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises621 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  Core.mk_realises 4238704 (dec_false fact1331) (dec_false fact1333) (dec_false fact1335) (dec_false fact1337) (dec_true fact1339) (dec_true fact1341) (dec_true fact1343) (dec_false fact1345) (dec_true fact1347) (dec_false fact1349) (dec_true fact1351) (dec_true fact1353) (dec_false fact1354) (dec_true fact1356) (dec_false fact1358) (dec_true fact1360) (dec_false fact1361) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1367) (dec_false fact1368) (dec_true fact1370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow621 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4238704 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1372, realises621⟩
-- 00000000001111010000001: sum(unit-interval-scott, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness632 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises632 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  Core.mk_realises 4242432 (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_false fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_true fact1395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow632 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242432 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1396, realises632⟩
-- 00000000101111010000001: sum(unit-interval-scott, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness633 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1398, fact1400, fact1402, fact1404, fact1405, fact1406, fact1407, fact1409, fact1410, fact1411, fact1412, fact1413, fact1415, fact1416, fact1417, fact1418, fact1419, fact1421, fact1423, fact1425, fact1426, fact1428, fact1429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises633 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  Core.mk_realises 4242688 (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1409) (dec_true fact1410) (dec_false fact1411) (dec_true fact1412) (dec_true fact1413) (dec_true fact1415) (dec_true fact1416) (dec_false fact1417) (dec_true fact1418) (dec_false fact1419) (dec_false fact1421) (dec_false fact1423) (dec_false fact1425) (dec_false fact1426) (dec_false fact1428) (dec_true fact1429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow633 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1430, realises633⟩
-- 00001110101111010000001: sum(unit-interval-scott, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness634 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1330, fact1332, fact1334, fact1336, fact1338, fact1340, fact1342, fact1344, fact1346, fact1348, fact1350, fact1352, fact1431, fact1355, fact1357, fact1359, fact1432, fact1362, fact1433, fact1434, fact1366, fact1435, fact1369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises634 : Core.studyRow ((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  Core.mk_realises 4242800 (dec_false fact1330) (dec_false fact1332) (dec_false fact1334) (dec_false fact1336) (dec_true fact1338) (dec_true fact1340) (dec_true fact1342) (dec_false fact1344) (dec_true fact1346) (dec_false fact1348) (dec_true fact1350) (dec_true fact1352) (dec_true fact1431) (dec_true fact1355) (dec_false fact1357) (dec_true fact1359) (dec_false fact1432) (dec_false fact1362) (dec_false fact1433) (dec_false fact1434) (dec_false fact1366) (dec_false fact1435) (dec_true fact1369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow634 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4242800 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UnitIntervalScottSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1371, realises634⟩
-- 00000000000101110000001: sum(omega-one, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness635 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises635 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  Core.mk_realises 4253696 (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_true fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow635 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1459, realises635⟩
-- 00001110000101110000001: sum(omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness640 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace))) := ⟨fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises640 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  Core.mk_realises 4253808 (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow640 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253808 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact1483, realises640⟩
-- 00000000011101110000001: sum(discrete-reals, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness644 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises644 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  Core.mk_realises 4255232 (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_true fact1506)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow644 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255232 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1507, realises644⟩
-- 00000000111101110000001: sum(discrete-reals, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness645 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1518, fact1519, fact1520, fact1521, fact1522, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises645 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  Core.mk_realises 4255488 (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_false fact1521) (dec_true fact1522) (dec_true fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow645 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255488 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1533, realises645⟩
-- 00001110111101110000001: sum(discrete-reals, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness646 : (¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises646 : Core.studyRow ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  Core.mk_realises 4255600 (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_false fact1546) (dec_true fact1547) (dec_true fact1548) (dec_true fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow646 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4255600 : Nat).testBit i.val) :=
  ⟨((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1557, realises646⟩
-- 00000000011111110000001: sum(either-or, product(closed-ray-omega-one, omega-one-succ-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness656 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) := ⟨fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises656 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  Core.mk_realises 4259328 (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow656 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))), inferInstance, fact1581, realises656⟩
-- 00000000111111110000001: sum(either-or, sum(omega-one-succ-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness657 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises657 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  Core.mk_realises 4259584 (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow657 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1605, realises657⟩
-- 00001110111111110000001: sum(either-or, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness658 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises658 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  Core.mk_realises 4259696 (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow658 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4259696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact1629, realises658⟩
-- 00000000011111111000001: product(closed-ray-omega-one, omega-one-succ-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness667 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) := ⟨fact286, fact288, fact290, fact292, fact294, fact296, fact298, fact300, fact10, fact463, fact14, fact19, fact545, fact23, fact473, fact310, fact309, fact313, fact315, fact317, fact33, fact36, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises667 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  Core.mk_realises 4324864 (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_false fact294) (dec_false fact296) (dec_false fact298) (dec_false fact300) (dec_false fact10) (dec_true fact463) (dec_true fact14) (dec_true fact19) (dec_true fact545) (dec_true fact23) (dec_true fact473) (dec_true fact310) (dec_true fact309) (dec_false fact313) (dec_false fact315) (dec_false fact317) (dec_false fact33) (dec_false fact36) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow667 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4324864 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)), inferInstance, fact40, realises667⟩
-- 00000000111111111000001: sum(omega-one-succ-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness668 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1397, fact1399, fact1401, fact1403, fact1298, fact1300, fact1302, fact1408, fact1305, fact1517, fact1308, fact1310, fact1414, fact1313, fact1523, fact1316, fact1630, fact1420, fact1422, fact1424, fact1322, fact1427, fact1326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises668 : Core.studyRow ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  Core.mk_realises 4325120 (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1403) (dec_false fact1298) (dec_false fact1300) (dec_false fact1302) (dec_false fact1408) (dec_true fact1305) (dec_true fact1517) (dec_true fact1308) (dec_true fact1310) (dec_true fact1414) (dec_true fact1313) (dec_true fact1523) (dec_true fact1316) (dec_true fact1630) (dec_false fact1420) (dec_false fact1422) (dec_false fact1424) (dec_false fact1322) (dec_false fact1427) (dec_true fact1326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow668 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1328, realises668⟩
-- 00001110111111111000001: omega-one-succ-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness669 : (¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T1Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (CompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneSuccScottSpace) := ⟨Shared02.fact412, Shared02.fact414, Shared02.fact408, Shared02.fact415, Shared02.fact406, Shared02.fact417, Shared02.fact411, Shared02.fact400, Shared02.fact409, Shared02.fact401, Shared02.fact402, fact18, fact274, fact17, fact213, Shared02.fact404, Shared02.fact403, Shared02.fact418, Shared02.fact407, Shared02.fact405, Shared02.fact399, Shared02.fact410, fact1325⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises669 : Core.studyRow (TopologyByExample.OmegaOneSuccScottSpace) = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  Core.mk_realises 4325232 (dec_false Shared02.fact412) (dec_false Shared02.fact414) (dec_false Shared02.fact408) (dec_false Shared02.fact415) (dec_true Shared02.fact406) (dec_true Shared02.fact417) (dec_true Shared02.fact411) (dec_false Shared02.fact400) (dec_true Shared02.fact409) (dec_true Shared02.fact401) (dec_true Shared02.fact402) (dec_true fact18) (dec_true fact274) (dec_true fact17) (dec_true fact213) (dec_true Shared02.fact404) (dec_true Shared02.fact403) (dec_false Shared02.fact418) (dec_false Shared02.fact407) (dec_false Shared02.fact405) (dec_false Shared02.fact399) (dec_false Shared02.fact410) (dec_true fact1325)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow669 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4325232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneSuccScottSpace), inferInstance, Shared02.fact413, realises669⟩
-- 00001110000101100000101: sum(omega-one, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness784 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises784 : Core.studyRow ((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  Core.mk_realises 5269616 (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_false fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_true fact1651) (dec_false fact1652) (dec_true fact1653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow784 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5269616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OmegaOne) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1654, realises784⟩
-- 10001110000101110000101: omega-one-closed-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness854 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(T1Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Finite (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (¬(Countable (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne))) ∧ (BaireSpace (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne)) := ⟨fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises854 : Core.studyRow (TopologyByExample.ClosedExtension TopologyByExample.OmegaOne) = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  Core.mk_realises 5302385 (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_false fact1662) (dec_false fact1663) (dec_false fact1664) (dec_false fact1665) (dec_true fact1666) (dec_false fact1667) (dec_true fact1668) (dec_true fact1669) (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_false fact1676) (dec_true fact1677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow854 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5302385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension TopologyByExample.OmegaOne), inferInstance, fact1678, realises854⟩
-- 10000000000111111000101: closed-extension(product(cofinite-naturals, omega-one-two-copies-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness878 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) := ⟨fact1679, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises878 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  Core.mk_realises 5371905 (dec_true fact1679) (dec_false fact1681) (dec_false fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_false fact1697) (dec_false fact1698) (dec_false fact1699) (dec_true fact1700) (dec_false fact1701) (dec_true fact1702)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow878 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5371905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) × (TopologyByExample.OmegaOneTwoCopiesAlexSpace))), inferInstance, fact1703, realises878⟩
-- 00000000111111111000101: sum(nat-top-scott, omega-one-two-copies-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness882 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) := ⟨fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises882 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  Core.mk_realises 5373696 (dec_false fact1704) (dec_false fact1705) (dec_false fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_true fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_true fact1724) (dec_false fact1725) (dec_true fact1726)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow882 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)), inferInstance, fact1727, realises882⟩
-- 10000001111111111000101: omega-one-two-copies-alexandrov
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness883 : (TopologyByExample.TDSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.BSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) ∧ (¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace)) ∧ (BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := ⟨Shared03.fact410, Shared03.fact411, Shared03.fact404, Shared03.fact412, Shared03.fact401, Shared03.fact408, Shared03.fact409, Shared03.fact390, Shared03.fact405, Shared03.fact391, Shared03.fact393, Shared03.fact399, Shared03.fact396, Shared03.fact398, Shared03.fact397, Shared03.fact395, Shared03.fact394, Shared03.fact414, Shared03.fact402, Shared03.fact400, Shared03.fact403, Shared03.fact407, Shared03.fact392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises883 : Core.studyRow (TopologyByExample.OmegaOneTwoCopiesAlexSpace) = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  Core.mk_realises 5373825 (dec_true Shared03.fact410) (dec_false Shared03.fact411) (dec_false Shared03.fact404) (dec_false Shared03.fact412) (dec_false Shared03.fact401) (dec_false Shared03.fact408) (dec_false Shared03.fact409) (dec_true Shared03.fact390) (dec_true Shared03.fact405) (dec_true Shared03.fact391) (dec_true Shared03.fact393) (dec_true Shared03.fact399) (dec_true Shared03.fact396) (dec_true Shared03.fact398) (dec_true Shared03.fact397) (dec_true Shared03.fact395) (dec_true Shared03.fact394) (dec_false Shared03.fact414) (dec_false Shared03.fact402) (dec_false Shared03.fact400) (dec_true Shared03.fact403) (dec_false Shared03.fact407) (dec_true Shared03.fact392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow883 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5373825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OmegaOneTwoCopiesAlexSpace), inferInstance, Shared03.fact406, realises883⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
