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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp7 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp11 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp13 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp23 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp30 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp32 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp33 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp34 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp35 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp37 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp38 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp40 := TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp41 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp42 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)
private noncomputable abbrev sp45 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp48 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp58 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp59 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp62 := TopologyByExample.SmythPowerdomain ℚ
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (ℚ)
private noncomputable abbrev sp64 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact648 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact1 : ¬(T1Space (sp39)) :=
  propLogic75 _ _ _ Shared01.fact651 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact3 : ¬(T2Space (sp39)) :=
  propLogic75 _ _ _ Shared01.fact653 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact4 : TopologyByExample.DSpace (sp39) :=
  propLogic74 _ _ _ Shared02.fact815 Shared01.fact642 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic74 _ _ _ Shared02.fact828 Shared01.fact654 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact6 : TopologyByExample.SoberSpace (sp39) :=
  propLogic74 _ _ _ Shared02.fact811 Shared01.fact647 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition7 : Nonempty TopologyByExample.Telophase := by
  have h17 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty TopologyByExample.SpecRealSpace := by
  have h19 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h19
private theorem fact9 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic33 _ _ _ Shared03.fact807 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic75 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic41 _ _ _ _ _ Shared03.fact815 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic75 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic33 _ _ _ Shared03.fact809 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic75 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic33 _ _ _ Shared03.fact808 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic75 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact812 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact18 : ¬(CompactSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact347 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact19 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact329 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact20 : ¬(PrespectralSpace (sp52)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared02.fact712 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp39)) :=
  propLogic75 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact639 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic37 _ _ _ Shared02.fact1048 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic75 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic33 _ _ _ Shared03.fact819 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic75 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact27 : ¬(Finite (sp52)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic33 _ _ _ Shared03.fact813 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp39)) :=
  propLogic75 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact29 : ¬(Countable (sp39)) :=
  propLogic75 _ _ _ Shared01.fact641 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact30 : ¬(FirstCountableTopology (sp52)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic38 _ _ Shared03.fact806 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp39)) :=
  propLogic75 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact32 : ¬(SecondCountableTopology (sp52)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic38 _ _ Shared03.fact816 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp39)) :=
  propLogic75 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact34 : ¬(BaireSpace (sp39)) :=
  propLogic76 _ _ _ Shared02.fact330 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact35 : T0Space (sp39) :=
  propLogic74 _ _ _ Shared02.fact352 Shared01.fact649 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic33 _ _ _ Shared01.fact648 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact37 : ¬(T1Space (sp21)) :=
  propLogic33 _ _ _ Shared01.fact651 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic33 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact39 : ¬(T2Space (sp21)) :=
  propLogic33 _ _ _ Shared01.fact653 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic37 _ _ _ Shared01.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic37 _ _ _ Shared01.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic37 _ _ _ Shared01.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic33 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic33 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic33 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic33 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic29 _ _ _ Shared02.fact728 Shared03.fact696 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic59 _ _ _ Shared01.fact745 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact49 : ¬(CompactSpace (sp21)) :=
  propLogic37 _ _ _ Shared01.fact743 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact50 : LocallyCompactSpace (sp52) :=
  propLogic29 _ _ _ Shared02.fact727 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp21) :=
  propLogic59 _ _ _ Shared01.fact744 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact52 : ¬(PrespectralSpace (sp21)) :=
  propLogic33 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic33 _ _ _ Shared01.fact639 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic33 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic33 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact56 : ¬(Finite (sp21)) :=
  propLogic33 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact57 : ¬(Countable (sp21)) :=
  propLogic33 _ _ _ Shared01.fact641 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact58 : ¬(FirstCountableTopology (sp21)) :=
  propLogic33 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact59 : ¬(SecondCountableTopology (sp21)) :=
  propLogic33 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact60 : ¬(BaireSpace (sp21)) :=
  propLogic37 _ _ _ Shared01.fact740 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact61 : T0Space (sp21) :=
  propLogic59 _ _ _ Shared01.fact734 Shared01.fact649 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact707 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact63 : ¬(T1Space (sp23)) :=
  propLogic75 _ _ _ Shared00.fact710 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact65 : ¬(T2Space (sp23)) :=
  propLogic75 _ _ _ Shared00.fact712 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact713 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact706 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic75 _ _ _ Shared00.fact683 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact702 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact684 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact687 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic74 _ _ _ Shared02.fact728 Shared00.fact692 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact74 : CompactSpace (sp23) :=
  propLogic74 _ _ _ Shared02.fact724 Shared00.fact690 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic74 _ _ _ Shared02.fact727 Shared00.fact700 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic76 _ _ _ Shared02.fact712 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic76 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic76 _ _ _ Shared02.fact1048 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact716 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact80 : ¬(Finite (sp23)) :=
  propLogic75 _ _ _ Shared00.fact696 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact81 : ¬(Countable (sp23)) :=
  propLogic75 _ _ _ Shared00.fact693 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact82 : ¬(FirstCountableTopology (sp23)) :=
  propLogic75 _ _ _ Shared00.fact697 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact83 : ¬(SecondCountableTopology (sp23)) :=
  propLogic75 _ _ _ Shared00.fact703 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact84 : ¬(BaireSpace (sp23)) :=
  propLogic75 _ _ _ Shared00.fact686 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact85 : T0Space (sp23) :=
  propLogic74 _ _ _ Shared02.fact743 Shared00.fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact640 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact87 : ¬(T1Space (sp31)) :=
  propLogic75 _ _ _ Shared00.fact643 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact634 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact89 : ¬(T2Space (sp31)) :=
  propLogic75 _ _ _ Shared00.fact645 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact90 : TopologyByExample.DSpace (sp31) :=
  propLogic74 _ _ _ Shared02.fact730 Shared00.fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact646 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact639 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic75 _ _ _ Shared00.fact615 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact636 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact616 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact618 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic74 _ _ _ Shared02.fact728 Shared00.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact98 : CompactSpace (sp31) :=
  propLogic74 _ _ _ Shared02.fact724 Shared00.fact621 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact99 : LocallyCompactSpace (sp31) :=
  propLogic74 _ _ _ Shared02.fact727 Shared00.fact635 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact100 : ¬(PrespectralSpace (sp31)) :=
  propLogic76 _ _ _ Shared02.fact712 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic76 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic76 _ _ _ Shared02.fact1048 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact649 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact104 : ¬(Finite (sp31)) :=
  propLogic75 _ _ _ Shared00.fact631 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact105 : ¬(Countable (sp31)) :=
  propLogic75 _ _ _ Shared00.fact625 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact106 : ¬(FirstCountableTopology (sp31)) :=
  propLogic75 _ _ _ Shared00.fact632 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact107 : ¬(SecondCountableTopology (sp31)) :=
  propLogic75 _ _ _ Shared00.fact638 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact108 : ¬(BaireSpace (sp31)) :=
  propLogic75 _ _ _ Shared00.fact617 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact109 : T0Space (sp31) :=
  propLogic74 _ _ _ Shared02.fact743 Shared00.fact641 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact110 : TopologyByExample.TDSpace (sp13) :=
  propLogic74 _ _ _ Shared01.fact1082 Shared01.fact310 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(T1Space (sp13)) :=
  propLogic75 _ _ _ Shared01.fact313 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(T2Space (sp13)) :=
  propLogic75 _ _ _ Shared01.fact315 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact316 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic75 _ _ _ Shared01.fact277 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact306 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic74 _ _ _ Shared01.fact1096 Shared01.fact291 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(CompactSpace (sp13)) :=
  propLogic76 _ _ _ Shared01.fact1089 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : LocallyCompactSpace (sp13) :=
  propLogic74 _ _ _ Shared01.fact1094 Shared01.fact302 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : PrespectralSpace (sp13) :=
  propLogic74 _ _ _ Shared01.fact1095 Shared01.fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(Finite (sp13)) :=
  propLogic75 _ _ _ Shared01.fact296 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(Countable (sp13)) :=
  propLogic75 _ _ _ Shared01.fact293 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(FirstCountableTopology (sp13)) :=
  propLogic76 _ _ _ Shared01.fact1077 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : ¬(SecondCountableTopology (sp13)) :=
  propLogic76 _ _ _ Shared01.fact1102 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(BaireSpace (sp13)) :=
  propLogic75 _ _ _ Shared01.fact281 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : T0Space (sp13) :=
  propLogic74 _ _ _ Shared01.fact1104 Shared01.fact312 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic76 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact135 : ¬(T1Space (sp11)) :=
  propLogic75 _ _ _ Shared01.fact313 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact301 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact137 : ¬(T2Space (sp11)) :=
  propLogic75 _ _ _ Shared01.fact315 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact294 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact316 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact308 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact141 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic75 _ _ _ Shared01.fact277 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact306 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic74 _ _ _ Shared03.fact696 Shared01.fact291 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : CompactSpace (sp11) :=
  propLogic74 _ _ _ Shared03.fact693 Shared01.fact286 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : LocallyCompactSpace (sp11) :=
  propLogic74 _ _ _ Shared03.fact686 Shared01.fact302 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : PrespectralSpace (sp11) :=
  propLogic74 _ _ _ Shared03.fact685 Shared01.fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact317 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(Finite (sp11)) :=
  propLogic75 _ _ _ Shared01.fact296 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(Countable (sp11)) :=
  propLogic75 _ _ _ Shared01.fact293 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(FirstCountableTopology (sp11)) :=
  propLogic76 _ _ _ Shared03.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : ¬(SecondCountableTopology (sp11)) :=
  propLogic76 _ _ _ Shared03.fact816 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(BaireSpace (sp11)) :=
  propLogic75 _ _ _ Shared01.fact281 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : T0Space (sp11) :=
  propLogic74 _ _ _ Shared03.fact699 Shared01.fact312 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic76 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(T1Space (sp24)) :=
  propLogic76 _ _ _ Shared03.fact715 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic75 _ _ _ Shared01.fact401 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(T2Space (sp24)) :=
  propLogic75 _ _ _ Shared01.fact410 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : TopologyByExample.DSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact700 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact388 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact378 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic75 _ _ _ Shared03.fact342 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact374 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact346 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact350 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact696 Shared01.fact395 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : CompactSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact693 Shared01.fact393 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : LocallyCompactSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact686 Shared01.fact402 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : PrespectralSpace (sp24) :=
  propLogic74 _ _ _ Shared03.fact685 Shared01.fact394 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact353 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact371 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic75 _ _ _ Shared01.fact412 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(Finite (sp24)) :=
  propLogic75 _ _ _ Shared03.fact362 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(Countable (sp24)) :=
  propLogic75 _ _ _ Shared03.fact356 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp24)) :=
  propLogic76 _ _ _ Shared03.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(SecondCountableTopology (sp24)) :=
  propLogic76 _ _ _ Shared03.fact816 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(BaireSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact348 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : T0Space (sp24) :=
  propLogic74 _ _ _ Shared03.fact699 Shared03.fact384 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact183 : ¬(T1Space (sp60)) :=
  propLogic33 _ _ _ Shared03.fact715 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact814 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact185 : ¬(T2Space (sp60)) :=
  propLogic33 _ _ _ Shared03.fact817 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact186 : TopologyByExample.DSpace (sp60) :=
  propLogic59 _ _ _ Shared02.fact815 Shared03.fact700 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact187 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic59 _ _ _ Shared02.fact828 Shared03.fact688 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact188 : TopologyByExample.SoberSpace (sp60) :=
  propLogic59 _ _ _ Shared02.fact811 Shared03.fact687 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic37 _ _ _ Shared02.fact798 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact821 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact801 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact800 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact193 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact812 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact194 : ¬(CompactSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact347 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact195 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact329 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact196 : ¬(PrespectralSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact809 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic59 _ _ _ Shared02.fact806 Shared03.fact811 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact348 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact819 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact200 : ¬(Finite (sp60)) :=
  propLogic37 _ _ _ Shared02.fact343 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact201 : ¬(Countable (sp60)) :=
  propLogic33 _ _ _ Shared03.fact812 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact202 : ¬(FirstCountableTopology (sp60)) :=
  propLogic33 _ _ _ Shared03.fact806 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact203 : ¬(SecondCountableTopology (sp60)) :=
  propLogic33 _ _ _ Shared03.fact816 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact204 : ¬(BaireSpace (sp60)) :=
  propLogic37 _ _ _ Shared02.fact330 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact205 : T0Space (sp60) :=
  propLogic59 _ _ _ Shared02.fact352 Shared03.fact699 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact206 : T0Space Prop := inferInstance
private theorem fact207 : Finite Prop := inferInstance
private theorem fact208 : AlexandrovDiscrete Prop :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact209 : TopologyByExample.TDSpace Prop :=
  propLogic7 _ _ _ fact206 fact208 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact210 : TopologyByExample.TDSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact188 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact211 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition212 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := by
  have h436 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  exact h436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty Prop := by
  have h438 : Nonempty Prop := inferInstance
  exact h438
private theorem fact214 : ¬(T1Space (sp58)) :=
  have _h437 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h439 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact215 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact216 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h446 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h447 : Nonempty Prop := condition213
  propLogic39 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact218 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact219 : ¬(T2Space (sp58)) :=
  have _h452 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h453 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact220 : TopologyByExample.SoberSpace Prop :=
  propLogic24 _ _ _ fact207 fact206 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact221 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact222 : TopologyByExample.DSpace Prop :=
  propLogic28 _ _ _ fact206 fact221 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact223 : TopologyByExample.DSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact209 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact224 : TopologyByExample.WellFilteredSpace (sp58) :=
  have _h464 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h465 : Nonempty Prop := condition213
  propLogic126 _ _ _ _ _ Shared03.fact219 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact225 : TopologyByExample.SoberSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact204 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h470 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h471 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact185 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h474 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h475 : Nonempty Prop := condition213
  propLogic40 _ _ _ _ _ Shared03.fact214 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h478 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h479 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact190 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h482 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h483 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact189 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h486 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h487 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact205 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact231 : ¬(CompactSpace (sp58)) :=
  have _h490 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h491 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact198 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact232 : ¬(LocallyCompactSpace (sp58)) :=
  have _h494 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h495 : Nonempty Prop := condition213
  propLogic99 _ _ _ Shared03.fact202 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact233 : ¬(PrespectralSpace (sp58)) :=
  have _h498 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h499 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact203 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact234 : TopologyByExample.CoherentSpace (sp58) :=
  have _h502 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h503 : Nonempty Prop := condition213
  propLogic127 _ _ _ _ _ Shared03.fact195 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h506 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h507 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h510 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h511 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(Finite (sp58)) :=
  have _h514 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h515 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact211 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact238 : ¬(Countable (sp58)) :=
  have _h518 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h519 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared03.fact208 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact239 : ¬(FirstCountableTopology (sp58)) :=
  have _h522 : Nonempty Prop := condition213
  propLogic38 _ _ Shared03.fact212 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact240 : ¬(SecondCountableTopology (sp58)) :=
  have _h525 : Nonempty Prop := condition213
  propLogic38 _ _ Shared03.fact215 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(BaireSpace (sp58)) :=
  have _h528 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h529 : Nonempty Prop := condition213
  propLogic58 _ _ _ _ _ _ _ Shared03.fact193 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact242 : T0Space (sp58) :=
  propLogic29 _ _ _ Shared03.fact216 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact243 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic37 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact244 : ¬(T1Space (sp15)) :=
  propLogic37 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic37 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact246 : ¬(T2Space (sp15)) :=
  propLogic37 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact247 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact248 : T1Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact247 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact249 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact250 : TopologyByExample.DSpace (sp42) :=
  propLogic29 _ _ _ fact249 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp15) :=
  propLogic59 _ _ _ Shared03.fact423 fact250 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact252 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact253 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact252 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact254 : T25Space TopologyByExample.Tangora :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact255 : T2Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact256 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact257 : TopologyByExample.SoberSpace (sp42) :=
  propLogic29 _ _ _ fact256 Shared03.fact546 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact258 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic2 _ _ fact257 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp42)))
private theorem fact259 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic59 _ _ _ Shared03.fact461 fact258 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact260 : TopologyByExample.SoberSpace (sp15) :=
  propLogic59 _ _ _ Shared03.fact460 fact257 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic37 _ _ _ Shared03.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition262 : Nonempty TopologyByExample.Tangora := by
  have h569 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition263 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h571 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h571
private theorem fact264 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h570 : Nonempty TopologyByExample.Tangora := condition262
  have _h572 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic41 _ _ _ _ _ Shared03.fact373 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic33 _ _ _ fact264 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h577 : Nonempty TopologyByExample.Tangora := condition262
  have _h578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic33 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h583 : Nonempty TopologyByExample.Tangora := condition262
  have _h584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact269 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic33 _ _ _ fact268 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact270 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact271 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact272 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic15 _ _ _ fact255 fact271 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact273 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact274 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact256 fact273 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  have _h597 : Nonempty TopologyByExample.Tangora := condition262
  have _h598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic37 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact276 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic33 _ _ _ fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact277 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact278 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact279 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact280 : ¬(CompactSpace (sp42)) :=
  have _h607 : Nonempty TopologyByExample.Tangora := condition262
  have _h608 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic37 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact281 : ¬(CompactSpace (sp15)) :=
  propLogic33 _ _ _ fact280 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact282 : ¬(LocallyCompactSpace (sp42)) :=
  have _h613 : Nonempty TopologyByExample.Tangora := condition262
  have _h614 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact283 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic33 _ _ _ fact282 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact285 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact286 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact285 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact287 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic6 _ _ _ fact284 fact286 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact288 : ¬(PrespectralSpace (sp42)) :=
  have _h627 : Nonempty TopologyByExample.Tangora := condition262
  have _h628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic37 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact289 : ¬(PrespectralSpace (sp15)) :=
  propLogic33 _ _ _ fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h633 : Nonempty TopologyByExample.Tangora := condition262
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic53 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic33 _ _ _ fact290 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h639 : Nonempty TopologyByExample.Tangora := condition262
  have _h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact370 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic33 _ _ _ fact292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic37 _ _ _ Shared03.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact295 : ¬(Finite (sp15)) :=
  propLogic37 _ _ _ Shared03.fact970 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact296 : ¬(Countable (sp42)) :=
  have _h649 : Nonempty TopologyByExample.Tangora := condition262
  have _h650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact355 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact297 : ¬(Countable (sp15)) :=
  propLogic33 _ _ _ fact296 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact298 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact299 : FirstCountableTopology (sp42) :=
  propLogic29 _ _ _ fact298 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact300 : FirstCountableTopology (sp15) :=
  propLogic59 _ _ _ Shared03.fact559 fact299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact301 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact302 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic20 _ _ fact301 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact303 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact304 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(SecondCountableTopology (sp42)) :=
  have _h665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic38 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact306 : ¬(SecondCountableTopology (sp15)) :=
  propLogic33 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact307 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact308 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition262
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact309 : ¬(BaireSpace (sp42)) :=
  have _h673 : Nonempty TopologyByExample.Tangora := condition262
  have _h674 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic58 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact310 : ¬(BaireSpace (sp15)) :=
  propLogic33 _ _ _ fact309 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact311 : T0Space TopologyByExample.Tangora :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact312 : T0Space (sp42) :=
  propLogic29 _ _ _ fact311 Shared03.fact383 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact313 : T0Space (sp15) :=
  propLogic59 _ _ _ Shared03.fact454 fact312 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact314 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact315 : TopologyByExample.TDSpace (sp34) :=
  propLogic29 _ _ _ fact314 Shared03.fact601 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h689 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h689
private theorem fact317 : ¬(T1Space (sp34)) :=
  have _h688 : Nonempty TopologyByExample.Tangora := condition262
  have _h690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic33 _ _ _ Shared03.fact632 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h693 : Nonempty TopologyByExample.Tangora := condition262
  have _h694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic39 _ _ _ Shared01.fact133 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact319 : ¬(T2Space (sp34)) :=
  have _h697 : Nonempty TopologyByExample.Tangora := condition262
  have _h698 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic33 _ _ _ Shared01.fact140 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact320 : TopologyByExample.DSpace (sp34) :=
  propLogic29 _ _ _ fact249 Shared03.fact573 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact321 : TopologyByExample.SoberSpace (sp34) :=
  propLogic29 _ _ _ fact256 Shared03.fact574 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact322 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp34)))
private theorem fact323 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact324 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact323 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact325 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp34)) :=
  have _h711 : Nonempty TopologyByExample.Tangora := condition262
  have _h712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact325 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic11 _ _ _ fact314 fact325 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  have _h717 : Nonempty TopologyByExample.Tangora := condition262
  have _h718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic40 _ _ _ _ _ fact327 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic11 _ _ _ fact314 fact325 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp34)) :=
  have _h725 : Nonempty TopologyByExample.Tangora := condition262
  have _h726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact330 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp34)) :=
  have _h729 : Nonempty TopologyByExample.Tangora := condition262
  have _h730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact329 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  have _h733 : Nonempty TopologyByExample.Tangora := condition262
  have _h734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact334 : ¬(CompactSpace (sp34)) :=
  have _h737 : Nonempty TopologyByExample.Tangora := condition262
  have _h738 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact335 : ¬(LocallyCompactSpace (sp34)) :=
  have _h741 : Nonempty TopologyByExample.Tangora := condition262
  have _h742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact336 : ¬(PrespectralSpace (sp34)) :=
  have _h745 : Nonempty TopologyByExample.Tangora := condition262
  have _h746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact337 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  have _h749 : Nonempty TopologyByExample.Tangora := condition262
  have _h750 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic53 _ _ _ _ _ Shared03.fact580 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  have _h753 : Nonempty TopologyByExample.Tangora := condition262
  have _h754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic33 _ _ _ Shared03.fact595 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h757 : Nonempty TopologyByExample.Tangora := condition262
  have _h758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic33 _ _ _ Shared01.fact143 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact340 : ¬(Finite (sp34)) :=
  have _h761 : Nonempty TopologyByExample.Tangora := condition262
  have _h762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic33 _ _ _ Shared01.fact131 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact341 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact342 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic20 _ _ fact341 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact343 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic3 _ _ fact342 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact344 : ¬(Countable (sp34)) :=
  have _h769 : Nonempty TopologyByExample.Tangora := condition262
  have _h770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic37 _ _ _ fact343 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : FirstCountableTopology (sp34) :=
  propLogic29 _ _ _ fact298 Shared03.fact591 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact346 : ¬(SecondCountableTopology (sp34)) :=
  have _h775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic38 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : ¬(BaireSpace (sp34)) :=
  have _h778 : Nonempty TopologyByExample.Tangora := condition262
  have _h779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic58 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : T0Space (sp34) :=
  propLogic29 _ _ _ fact311 Shared03.fact600 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact349 : TopologyByExample.TDSpace (sp42) :=
  propLogic29 _ _ _ fact314 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact350 : T1Space (sp42) :=
  propLogic29 _ _ _ fact248 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h788 : Nonempty TopologyByExample.Tangora := condition262
  have _h789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic39 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact352 : ¬(T2Space (sp42)) :=
  have _h792 : Nonempty TopologyByExample.Tangora := condition262
  have _h793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact755 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h796 : Nonempty TopologyByExample.Tangora := condition262
  have _h797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h800 : Nonempty TopologyByExample.Tangora := condition262
  have _h801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact355 : ¬(Finite (sp42)) :=
  have _h804 : Nonempty TopologyByExample.Tangora := condition262
  have _h805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact361 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact356 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic30 _ _ fact243 («conditional_rule.open-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition357 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h811 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h811
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition358 : Nonempty (sp15) := by
  have h812 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  let : Nonempty TopologyByExample.NatTopScottSpace := h812
  have h810 : Nonempty (sp15) := inferInstance
  exact h810
private theorem fact359 : ¬(T1Space (sp2)) :=
  have _h813 : Nonempty (sp15) := condition358
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact360 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h816 : Nonempty (sp15) := condition358
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact361 : ¬(T2Space (sp2)) :=
  have _h819 : Nonempty (sp15) := condition358
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact362 : TopologyByExample.DSpace (sp2) :=
  propLogic31 _ _ fact251 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact363 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic31 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact364 : TopologyByExample.SoberSpace (sp2) :=
  propLogic31 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact365 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact366 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic30 _ _ fact265 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact367 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic30 _ _ fact267 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact368 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic30 _ _ fact269 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact369 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic30 _ _ fact276 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact370 : CompactSpace (sp2) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact371 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic30 _ _ fact283 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact372 : ¬(PrespectralSpace (sp2)) :=
  propLogic30 _ _ fact289 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact373 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic30 _ _ fact291 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic30 _ _ fact293 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h848 : Nonempty (sp15) := condition358
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact376 : ¬(Finite (sp2)) :=
  propLogic30 _ _ fact295 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact377 : ¬(Countable (sp2)) :=
  propLogic30 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact378 : FirstCountableTopology (sp2) :=
  propLogic31 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact379 : ¬(SecondCountableTopology (sp2)) :=
  propLogic30 _ _ fact306 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact380 : ¬(BaireSpace (sp2)) :=
  propLogic30 _ _ fact310 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact381 : T0Space (sp2) :=
  propLogic31 _ _ fact313 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact382 : TopologyByExample.TDSpace (sp20) :=
  propLogic31 _ _ fact349 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty (sp42) := by
  have h866 : Nonempty TopologyByExample.Tangora := condition262
  let : Nonempty TopologyByExample.Tangora := h866
  have h867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h867
  have h865 : Nonempty (sp42) := inferInstance
  exact h865
private theorem fact384 : ¬(T1Space (sp20)) :=
  have _h868 : Nonempty (sp42) := condition383
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h871 : Nonempty (sp42) := condition383
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact386 : ¬(T2Space (sp20)) :=
  have _h874 : Nonempty (sp42) := condition383
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact387 : TopologyByExample.DSpace (sp20) :=
  propLogic31 _ _ fact250 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact388 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic31 _ _ fact258 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact389 : TopologyByExample.SoberSpace (sp20) :=
  propLogic31 _ _ fact257 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact390 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic30 _ _ fact353 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic30 _ _ fact264 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic30 _ _ fact266 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact393 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic30 _ _ fact268 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact394 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic30 _ _ fact275 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact395 : CompactSpace (sp20) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact396 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic30 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact397 : ¬(PrespectralSpace (sp20)) :=
  propLogic30 _ _ fact288 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact398 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic30 _ _ fact290 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic30 _ _ fact292 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h903 : Nonempty (sp42) := condition383
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact401 : ¬(Finite (sp20)) :=
  propLogic30 _ _ fact355 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact402 : ¬(Countable (sp20)) :=
  propLogic30 _ _ fact296 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact403 : FirstCountableTopology (sp20) :=
  propLogic31 _ _ fact299 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact404 : ¬(SecondCountableTopology (sp20)) :=
  propLogic30 _ _ fact305 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact405 : ¬(BaireSpace (sp20)) :=
  propLogic30 _ _ fact309 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact406 : T0Space (sp20) :=
  propLogic31 _ _ fact312 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact407 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact408 : ¬(T1Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact410 : ¬(T2Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact411 : TopologyByExample.DSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact423 fact249 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact412 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic2 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact413 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact461 fact412 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact414 : TopologyByExample.SoberSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact460 fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact415 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic44 _ _ _ Shared03.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic47 _ _ _ fact327 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic47 _ _ _ fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic47 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic47 _ _ _ fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact420 : ¬(CompactSpace (sp49)) :=
  propLogic47 _ _ _ fact279 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact421 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic47 _ _ _ fact273 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact422 : ¬(PrespectralSpace (sp49)) :=
  propLogic47 _ _ _ fact287 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact423 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact424 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic60 _ _ _ Shared03.fact405 fact423 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact425 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic47 _ _ _ fact425 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact428 : ¬(Finite (sp49)) :=
  propLogic44 _ _ _ Shared03.fact970 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact429 : ¬(Countable (sp49)) :=
  propLogic47 _ _ _ fact343 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact430 : FirstCountableTopology (sp49) :=
  propLogic60 _ _ _ Shared03.fact559 fact298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact431 : ¬(SecondCountableTopology (sp49)) :=
  propLogic47 _ _ _ fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact432 : ¬(BaireSpace (sp49)) :=
  propLogic47 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact433 : T0Space (sp49) :=
  propLogic60 _ _ _ Shared03.fact454 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : TopologyByExample.TDSpace (sp61) :=
  propLogic29 _ _ _ fact314 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact435 : ¬(T1Space (sp61)) :=
  have _h974 : Nonempty TopologyByExample.Tangora := condition262
  have _h975 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact436 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h978 : Nonempty TopologyByExample.Tangora := condition262
  have _h979 : Nonempty Prop := condition213
  propLogic39 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact437 : ¬(T2Space (sp61)) :=
  have _h982 : Nonempty TopologyByExample.Tangora := condition262
  have _h983 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact438 : TopologyByExample.DSpace (sp61) :=
  propLogic29 _ _ _ fact249 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact439 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h988 : Nonempty TopologyByExample.Tangora := condition262
  have _h989 : Nonempty Prop := condition213
  propLogic126 _ _ _ _ _ fact412 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact440 : TopologyByExample.SoberSpace (sp61) :=
  propLogic29 _ _ _ fact256 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h994 : Nonempty TopologyByExample.Tangora := condition262
  have _h995 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact325 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h998 : Nonempty TopologyByExample.Tangora := condition262
  have _h999 : Nonempty Prop := condition213
  propLogic40 _ _ _ _ _ fact327 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1002 : Nonempty TopologyByExample.Tangora := condition262
  have _h1003 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact330 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1006 : Nonempty TopologyByExample.Tangora := condition262
  have _h1007 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact329 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1010 : Nonempty TopologyByExample.Tangora := condition262
  have _h1011 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact446 : ¬(CompactSpace (sp61)) :=
  have _h1014 : Nonempty TopologyByExample.Tangora := condition262
  have _h1015 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact447 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1018 : Nonempty TopologyByExample.Tangora := condition262
  have _h1019 : Nonempty Prop := condition213
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact448 : ¬(PrespectralSpace (sp61)) :=
  have _h1022 : Nonempty TopologyByExample.Tangora := condition262
  have _h1023 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact449 : TopologyByExample.CoherentSpace (sp61) :=
  have _h1026 : Nonempty TopologyByExample.Tangora := condition262
  have _h1027 : Nonempty Prop := condition213
  propLogic127 _ _ _ _ _ fact423 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact450 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1030 : Nonempty TopologyByExample.Tangora := condition262
  have _h1031 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact425 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact451 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact452 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic5 _ _ _ fact206 fact451 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1038 : Nonempty TopologyByExample.Tangora := condition262
  have _h1039 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact452 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact454 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact455 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1044 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1043 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic64 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact454 fact323 h1044
  exact h1043
private theorem fact456 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic14 _ _ _ fact248 fact455 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact457 : ¬(Finite (sp61)) :=
  have _h1046 : Nonempty TopologyByExample.Tangora := condition262
  have _h1047 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact456 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact458 : ¬(Countable (sp61)) :=
  have _h1050 : Nonempty TopologyByExample.Tangora := condition262
  have _h1051 : Nonempty Prop := condition213
  propLogic37 _ _ _ fact343 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact459 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact460 : FirstCountableTopology Prop :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact461 : FirstCountableTopology (sp61) :=
  propLogic29 _ _ _ fact298 fact460 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(SecondCountableTopology (sp61)) :=
  have _h1060 : Nonempty Prop := condition213
  propLogic38 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(BaireSpace (sp61)) :=
  have _h1063 : Nonempty TopologyByExample.Tangora := condition262
  have _h1064 : Nonempty Prop := condition213
  propLogic58 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : T0Space (sp61) :=
  propLogic29 _ _ _ fact311 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic30 _ _ fact407 («conditional_rule.open-extension-t-d» (X := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition466 : Nonempty (sp49) := by
  have h1072 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  let : Nonempty TopologyByExample.NatTopScottSpace := h1072
  have h1071 : Nonempty (sp49) := inferInstance
  exact h1071
private theorem fact467 : ¬(T1Space (sp27)) :=
  have _h1073 : Nonempty (sp49) := condition466
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1076 : Nonempty (sp49) := condition466
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact469 : ¬(T2Space (sp27)) :=
  have _h1079 : Nonempty (sp49) := condition466
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact470 : TopologyByExample.DSpace (sp27) :=
  propLogic31 _ _ fact411 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact471 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic31 _ _ fact413 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact472 : TopologyByExample.SoberSpace (sp27) :=
  propLogic31 _ _ fact414 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact473 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic30 _ _ fact415 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact474 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic30 _ _ fact416 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact475 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic30 _ _ fact417 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact476 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic30 _ _ fact418 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact477 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic30 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact478 : CompactSpace (sp27) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact479 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic30 _ _ fact421 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact480 : ¬(PrespectralSpace (sp27)) :=
  propLogic30 _ _ fact422 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact481 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic31 _ _ fact424 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact482 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic30 _ _ fact426 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact483 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1108 : Nonempty (sp49) := condition466
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact484 : ¬(Finite (sp27)) :=
  propLogic30 _ _ fact428 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact485 : ¬(Countable (sp27)) :=
  propLogic30 _ _ fact429 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact486 : FirstCountableTopology (sp27) :=
  propLogic31 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact487 : ¬(SecondCountableTopology (sp27)) :=
  propLogic30 _ _ fact431 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact488 : ¬(BaireSpace (sp27)) :=
  propLogic30 _ _ fact432 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact489 : T0Space (sp27) :=
  propLogic31 _ _ fact433 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact490 : TopologyByExample.TDSpace (sp56) :=
  propLogic63 _ _ fact314 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact491 : ¬(T1Space (sp56)) :=
  have _h1125 : Nonempty TopologyByExample.Tangora := condition262
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact492 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1128 : Nonempty TopologyByExample.Tangora := condition262
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact493 : ¬(T2Space (sp56)) :=
  have _h1131 : Nonempty TopologyByExample.Tangora := condition262
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact494 : TopologyByExample.DSpace (sp56) :=
  propLogic63 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact495 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic63 _ _ fact412 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact496 : TopologyByExample.SoberSpace (sp56) :=
  propLogic63 _ _ fact256 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact497 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic62 _ _ fact325 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact498 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic62 _ _ fact327 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact499 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic62 _ _ fact330 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact500 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic62 _ _ fact329 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact501 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic62 _ _ fact274 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact502 : CompactSpace (sp56) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact503 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic62 _ _ fact273 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact504 : ¬(PrespectralSpace (sp56)) :=
  propLogic62 _ _ fact287 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact505 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic63 _ _ fact423 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic62 _ _ fact425 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1160 : Nonempty TopologyByExample.Tangora := condition262
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact508 : ¬(Finite (sp56)) :=
  propLogic62 _ _ fact456 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact509 : ¬(Countable (sp56)) :=
  propLogic62 _ _ fact343 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact510 : FirstCountableTopology (sp56) :=
  propLogic63 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact511 : ¬(SecondCountableTopology (sp56)) :=
  propLogic62 _ _ fact304 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact512 : ¬(BaireSpace (sp56)) :=
  propLogic62 _ _ fact308 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact513 : T0Space (sp56) :=
  propLogic63 _ _ fact311 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact514 : TopologyByExample.TDSpace (sp64) :=
  propLogic61 _ _ _ Shared02.fact820 Shared02.fact155 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact515 : T1Space (sp64) :=
  propLogic61 _ _ _ Shared02.fact336 Shared03.fact865 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact516 : T2Space (sp64) :=
  propLogic61 _ _ _ Shared02.fact327 Shared03.fact864 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact517 : TopologyByExample.KCSpace (sp64) :=
  propLogic1 _ _ fact516 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp64)))
private theorem fact518 : TopologyByExample.DSpace (sp64) :=
  propLogic61 _ _ _ Shared02.fact815 Shared03.fact866 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact519 : TopologyByExample.SoberSpace (sp64) :=
  propLogic61 _ _ _ Shared02.fact811 Shared02.fact153 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact520 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic2 _ _ fact519 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition521 : Nonempty ℚ := by
  have h1189 : Nonempty ℚ := inferInstance
  exact h1189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition522 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1192 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1192
  have h1193 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1192
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1193
  have h1191 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1192
    let h_infinite := h1193
    exact (inferInstance))
  exact h1191
private theorem fact523 : ¬(AlexandrovDiscrete (sp64)) :=
  have _h1190 : Nonempty ℚ := condition521
  have _h1194 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic19 _ _ _ Shared02.fact798 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  have _h1197 : Nonempty ℚ := condition521
  have _h1198 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic128 _ _ _ _ _ Shared02.fact821 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp64)) :=
  have _h1201 : Nonempty ℚ := condition521
  have _h1202 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic19 _ _ _ Shared02.fact801 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp64)) :=
  have _h1205 : Nonempty ℚ := condition521
  have _h1206 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic19 _ _ _ Shared02.fact800 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  have _h1209 : Nonempty ℚ := condition521
  have _h1210 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic19 _ _ _ Shared02.fact812 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact528 : ¬(CompactSpace (sp64)) :=
  have _h1213 : Nonempty ℚ := condition521
  have _h1214 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic129 _ _ _ Shared03.fact834 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact529 : ¬(LocallyCompactSpace (sp64)) :=
  have _h1217 : Nonempty ℚ := condition521
  have _h1218 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic130 _ _ _ Shared02.fact329 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact530 : ¬(PrespectralSpace (sp64)) :=
  have _h1221 : Nonempty ℚ := condition521
  have _h1222 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic19 _ _ _ Shared02.fact809 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact531 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp64)))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  have _h1227 : Nonempty ℚ := condition521
  have _h1228 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic129 _ _ _ Shared03.fact857 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact533 : ZeroDimensionalSpace (sp64) :=
  propLogic61 _ _ _ Shared01.fact733 Shared03.fact860 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact534 : ¬(Finite (sp64)) :=
  have _h1233 : Nonempty ℚ := condition521
  have _h1234 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic129 _ _ _ Shared03.fact833 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact535 : ¬(Countable (sp64)) :=
  have _h1237 : Nonempty ℚ := condition521
  have _h1238 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic129 _ _ _ Shared03.fact846 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact536 : FirstCountableTopology (sp64) :=
  propLogic61 _ _ _ Shared02.fact345 Shared03.fact849 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact537 : ¬(SecondCountableTopology (sp64)) :=
  have _h1243 : Nonempty ℚ := condition521
  propLogic95 _ _ Shared03.fact871 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact538 : ¬(BaireSpace (sp64)) :=
  have _h1246 : Nonempty ℚ := condition521
  have _h1247 : Nonempty (WithDiscreteTopology ℝ) := condition522
  propLogic131 _ _ _ _ _ _ _ Shared02.fact330 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact539 : T0Space (sp64) :=
  propLogic61 _ _ _ Shared02.fact352 Shared03.fact874 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact540 : TopologyByExample.TDSpace (sp38) :=
  propLogic74 _ _ _ Shared02.fact820 Shared00.fact860 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact541 : ¬(T1Space (sp38)) :=
  propLogic75 _ _ _ Shared00.fact862 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact856 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact543 : ¬(T2Space (sp38)) :=
  propLogic75 _ _ _ Shared00.fact863 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact852 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact864 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact859 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic75 _ _ _ Shared00.fact839 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact858 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact840 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact843 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic76 _ _ _ Shared02.fact812 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact552 : ¬(CompactSpace (sp38)) :=
  propLogic76 _ _ _ Shared02.fact347 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact553 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic76 _ _ _ Shared02.fact329 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact554 : ¬(PrespectralSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact847 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact844 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition556 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1286 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1286
private theorem fact557 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1285 : Nonempty TopologyByExample.Telophase := condition7
  have _h1287 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic37 _ _ _ Shared02.fact1048 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic75 _ _ _ fact557 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact559 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1292 : Nonempty TopologyByExample.Telophase := condition7
  have _h1293 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic33 _ _ _ Shared02.fact796 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact560 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic75 _ _ _ fact559 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact561 : ¬(Finite (sp51)) :=
  have _h1298 : Nonempty TopologyByExample.Telophase := condition7
  have _h1299 : Nonempty TopologyByExample.NatUpperSpace := condition556
  propLogic33 _ _ _ Shared02.fact777 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact562 : ¬(Finite (sp38)) :=
  propLogic75 _ _ _ fact561 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact563 : ¬(Countable (sp38)) :=
  propLogic75 _ _ _ Shared00.fact851 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact564 : FirstCountableTopology (sp38) :=
  propLogic74 _ _ _ Shared02.fact345 Shared00.fact855 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact565 : SecondCountableTopology (sp51) :=
  propLogic29 _ _ _ Shared02.fact732 Shared03.fact977 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : SecondCountableTopology (sp38) :=
  propLogic74 _ _ _ Shared02.fact823 fact565 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact567 : ¬(BaireSpace (sp38)) :=
  propLogic75 _ _ _ Shared00.fact841 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact568 : T0Space (sp38) :=
  propLogic74 _ _ _ Shared02.fact352 Shared00.fact861 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact569 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact575 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact570 : ¬(T1Space (sp25)) :=
  propLogic33 _ _ _ Shared02.fact578 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact568 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(T2Space (sp25)) :=
  propLogic33 _ _ _ Shared02.fact580 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : TopologyByExample.DSpace (sp63) :=
  propLogic28 _ _ _ Shared02.fact730 Shared02.fact815 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact574 : TopologyByExample.DSpace (sp25) :=
  propLogic59 _ _ _ fact573 Shared02.fact559 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact581 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact574 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic33 _ _ _ Shared02.fact534 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact572 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact541 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1340 : Nonempty TopologyByExample.Telophase := condition7
  have _h1341 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact812 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact582 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic37 _ _ _ fact581 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : ¬(CompactSpace (sp63)) :=
  have _h1346 : Nonempty TopologyByExample.Telophase := condition7
  have _h1347 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact347 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact584 : ¬(CompactSpace (sp25)) :=
  propLogic37 _ _ _ fact583 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1352 : Nonempty TopologyByExample.Telophase := condition7
  have _h1353 : Nonempty ℚ := condition521
  propLogic48 _ _ _ Shared02.fact329 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact586 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic37 _ _ _ fact585 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(PrespectralSpace (sp63)) :=
  have _h1358 : Nonempty TopologyByExample.Telophase := condition7
  have _h1359 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact809 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact588 : ¬(PrespectralSpace (sp25)) :=
  propLogic37 _ _ _ fact587 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h1364 : Nonempty TopologyByExample.Telophase := condition7
  have _h1365 : Nonempty ℚ := condition521
  propLogic57 _ _ _ _ _ Shared02.fact722 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact590 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic37 _ _ _ fact589 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1370 : Nonempty TopologyByExample.Telophase := condition7
  have _h1371 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact348 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact592 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic37 _ _ _ fact591 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact584 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(Finite (sp25)) :=
  propLogic33 _ _ _ Shared02.fact563 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(Countable (sp63)) :=
  have _h1380 : Nonempty TopologyByExample.Telophase := condition7
  have _h1381 : Nonempty ℚ := condition521
  propLogic44 _ _ _ Shared02.fact1046 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact596 : ¬(Countable (sp25)) :=
  propLogic37 _ _ _ fact595 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : FirstCountableTopology (sp63) :=
  propLogic28 _ _ _ Shared02.fact733 Shared02.fact345 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact598 : FirstCountableTopology (sp25) :=
  propLogic59 _ _ _ fact597 Shared02.fact566 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : SecondCountableTopology (sp63) :=
  propLogic28 _ _ _ Shared02.fact732 Shared02.fact823 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact600 : SecondCountableTopology (sp25) :=
  propLogic59 _ _ _ fact599 Shared02.fact573 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(BaireSpace (sp25)) :=
  propLogic33 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : T0Space (sp63) :=
  propLogic28 _ _ _ Shared02.fact743 Shared02.fact352 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact603 : T0Space (sp25) :=
  propLogic59 _ _ _ fact602 Shared02.fact577 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact742 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact605 : ¬(T1Space (sp35)) :=
  propLogic75 _ _ _ Shared02.fact745 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact606 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact735 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact607 : ¬(T2Space (sp35)) :=
  propLogic75 _ _ _ Shared02.fact746 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact608 : TopologyByExample.DSpace (sp35) :=
  propLogic74 _ _ _ Shared02.fact815 Shared02.fact731 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact609 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic74 _ _ _ Shared02.fact828 Shared02.fact747 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact610 : TopologyByExample.SoberSpace (sp35) :=
  propLogic74 _ _ _ Shared02.fact811 Shared02.fact741 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
private theorem fact611 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic75 _ _ _ Shared02.fact711 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact738 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact613 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact714 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact614 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact721 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact615 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact812 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact616 : ¬(CompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact347 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact617 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact329 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact618 : ¬(PrespectralSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact726 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact619 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic75 _ _ _ Shared02.fact723 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact620 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1432 : Nonempty TopologyByExample.Telophase := condition7
  have _h1433 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic37 _ _ _ Shared02.fact1048 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact621 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic75 _ _ _ fact620 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact622 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1438 : Nonempty TopologyByExample.Telophase := condition7
  have _h1439 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic33 _ _ _ Shared03.fact991 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact623 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic75 _ _ _ fact622 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact624 : ¬(Finite (sp48)) :=
  have _h1444 : Nonempty TopologyByExample.Telophase := condition7
  have _h1445 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic33 _ _ _ Shared03.fact970 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact625 : ¬(Finite (sp35)) :=
  propLogic75 _ _ _ fact624 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact626 : ¬(Countable (sp48)) :=
  have _h1450 : Nonempty TopologyByExample.Telophase := condition7
  have _h1451 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic37 _ _ _ Shared02.fact1046 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact627 : ¬(Countable (sp35)) :=
  propLogic75 _ _ _ fact626 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact628 : FirstCountableTopology (sp35) :=
  propLogic74 _ _ _ Shared02.fact345 Shared02.fact734 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact629 : SecondCountableTopology (sp35) :=
  propLogic74 _ _ _ Shared02.fact823 Shared02.fact739 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact630 : ¬(BaireSpace (sp35)) :=
  propLogic76 _ _ _ Shared02.fact330 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact631 : T0Space (sp35) :=
  propLogic74 _ _ _ Shared02.fact352 Shared02.fact744 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact632 : TopologyByExample.TDSpace (sp63) :=
  propLogic28 _ _ _ Shared02.fact718 Shared02.fact820 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact633 : T1Space (sp63) :=
  propLogic28 _ _ _ Shared02.fact717 Shared02.fact336 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1467 : Nonempty TopologyByExample.Telophase := condition7
  have _h1468 : Nonempty ℚ := condition521
  propLogic45 _ _ _ Shared02.fact1047 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact635 : ¬(T2Space (sp63)) :=
  have _h1471 : Nonempty TopologyByExample.Telophase := condition7
  have _h1472 : Nonempty ℚ := condition521
  propLogic44 _ _ _ Shared02.fact1049 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact636 : TopologyByExample.SoberSpace (sp63) :=
  propLogic28 _ _ _ Shared02.fact740 Shared02.fact811 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact637 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic2 _ _ fact636 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1479 : Nonempty TopologyByExample.Telophase := condition7
  have _h1480 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact798 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact639 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1483 : Nonempty TopologyByExample.Telophase := condition7
  have _h1484 : Nonempty ℚ := condition521
  propLogic49 _ _ _ _ _ Shared02.fact821 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact640 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1487 : Nonempty TopologyByExample.Telophase := condition7
  have _h1488 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact801 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact641 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1491 : Nonempty TopologyByExample.Telophase := condition7
  have _h1492 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact800 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact642 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1495 : Nonempty TopologyByExample.Telophase := condition7
  have _h1496 : Nonempty ℚ := condition521
  propLogic44 _ _ _ Shared02.fact1051 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact643 : ¬(Finite (sp63)) :=
  have _h1499 : Nonempty TopologyByExample.Telophase := condition7
  have _h1500 : Nonempty ℚ := condition521
  propLogic47 _ _ _ Shared02.fact343 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact644 : ¬(BaireSpace (sp63)) :=
  have _h1503 : Nonempty TopologyByExample.Telophase := condition7
  have _h1504 : Nonempty ℚ := condition521
  propLogic69 _ _ _ _ _ _ _ Shared02.fact330 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact645 : TopologyByExample.TDSpace (sp18) :=
  propLogic31 _ _ fact540 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition646 : Nonempty (sp38) := by
  have h1510 : Nonempty ℚ := condition521
  let : Nonempty ℚ := h1510
  have h1509 : Nonempty (sp38) := inferInstance
  exact h1509
private theorem fact647 : ¬(T1Space (sp18)) :=
  have _h1511 : Nonempty (sp38) := condition646
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact648 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1514 : Nonempty (sp38) := condition646
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact649 : ¬(T2Space (sp18)) :=
  have _h1517 : Nonempty (sp38) := condition646
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact650 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic30 _ _ fact544 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact651 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic30 _ _ fact545 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact652 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic30 _ _ fact546 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact653 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic30 _ _ fact547 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact654 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic30 _ _ fact548 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact655 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic30 _ _ fact549 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact656 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic30 _ _ fact550 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact657 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic30 _ _ fact551 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact658 : CompactSpace (sp18) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact659 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic30 _ _ fact553 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact660 : ¬(PrespectralSpace (sp18)) :=
  propLogic30 _ _ fact554 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact661 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic30 _ _ fact555 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact662 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic30 _ _ fact558 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact663 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1546 : Nonempty (sp38) := condition646
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact664 : ¬(Finite (sp18)) :=
  propLogic30 _ _ fact562 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact665 : ¬(Countable (sp18)) :=
  propLogic30 _ _ fact563 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact666 : FirstCountableTopology (sp18) :=
  propLogic31 _ _ fact564 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact667 : SecondCountableTopology (sp18) :=
  propLogic31 _ _ fact566 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact668 : ¬(BaireSpace (sp18)) :=
  propLogic30 _ _ fact567 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact669 : T0Space (sp18) :=
  propLogic31 _ _ fact568 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact670 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic30 _ _ fact569 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition671 : Nonempty (sp63) := by
  have h1565 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1565
  have h1566 : Nonempty ℚ := condition521
  let : Nonempty ℚ := h1566
  have h1564 : Nonempty (sp63) := inferInstance
  exact h1564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition672 : Nonempty (sp25) := by
  have h1567 : Nonempty (sp63) := condition671
  let : Nonempty (sp63) := h1567
  have h1563 : Nonempty (sp25) := inferInstance
  exact h1563
private theorem fact673 : ¬(T1Space (sp5)) :=
  have _h1568 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1571 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact675 : ¬(T2Space (sp5)) :=
  have _h1574 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact676 : TopologyByExample.DSpace (sp5) :=
  propLogic31 _ _ fact574 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact677 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic30 _ _ fact575 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact678 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic30 _ _ fact576 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact679 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ fact577 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact680 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic30 _ _ fact578 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact681 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic30 _ _ fact579 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact682 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic30 _ _ fact580 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact683 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic30 _ _ fact582 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact684 : CompactSpace (sp5) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact685 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic30 _ _ fact586 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact686 : ¬(PrespectralSpace (sp5)) :=
  propLogic30 _ _ fact588 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact687 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic30 _ _ fact590 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact688 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic30 _ _ fact592 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact689 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1603 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact690 : ¬(Finite (sp5)) :=
  propLogic30 _ _ fact594 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact691 : ¬(Countable (sp5)) :=
  propLogic30 _ _ fact596 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact692 : FirstCountableTopology (sp5) :=
  propLogic31 _ _ fact598 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact693 : SecondCountableTopology (sp5) :=
  propLogic31 _ _ fact600 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact694 : ¬(BaireSpace (sp5)) :=
  propLogic30 _ _ fact601 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact695 : T0Space (sp5) :=
  propLogic31 _ _ fact603 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact696 : TopologyByExample.TDSpace (sp47) :=
  propLogic31 _ _ fact632 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact697 : TopologyByExample.TDSpace (sp29) :=
  propLogic60 _ _ _ Shared03.fact325 fact696 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact698 : ¬(T1Space (sp47)) :=
  have _h1623 : Nonempty (sp63) := condition671
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact699 : ¬(T1Space (sp29)) :=
  propLogic47 _ _ _ fact698 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact622 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact701 : ¬(T2Space (sp29)) :=
  propLogic44 _ _ _ Shared03.fact634 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact702 : TopologyByExample.DSpace (sp47) :=
  propLogic31 _ _ fact573 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact703 : TopologyByExample.DSpace (sp29) :=
  propLogic60 _ _ _ Shared03.fact293 fact702 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact704 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact294 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact705 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact295 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact706 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic44 _ _ _ Shared03.fact290 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact707 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact326 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact708 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact297 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact709 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact296 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact710 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic30 _ _ fact581 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact711 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic47 _ _ _ fact710 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact712 : CompactSpace (sp47) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact713 : CompactSpace (sp29) :=
  propLogic60 _ _ _ Shared03.fact613 fact712 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact714 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic30 _ _ fact585 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact715 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic47 _ _ _ fact714 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact716 : ¬(PrespectralSpace (sp47)) :=
  propLogic30 _ _ fact587 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact717 : ¬(PrespectralSpace (sp29)) :=
  propLogic47 _ _ _ fact716 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact718 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic30 _ _ fact589 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact719 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic47 _ _ _ fact718 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact720 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic30 _ _ fact591 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact721 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic47 _ _ _ fact720 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact722 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact638 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact723 : ¬(Finite (sp29)) :=
  propLogic44 _ _ _ Shared03.fact318 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact724 : ¬(Countable (sp47)) :=
  propLogic30 _ _ fact595 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact725 : ¬(Countable (sp29)) :=
  propLogic47 _ _ _ fact724 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact726 : FirstCountableTopology (sp47) :=
  propLogic31 _ _ fact597 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact727 : FirstCountableTopology (sp29) :=
  propLogic60 _ _ _ Shared03.fact321 fact726 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact728 : SecondCountableTopology (sp47) :=
  propLogic31 _ _ fact599 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact729 : SecondCountableTopology (sp29) :=
  propLogic60 _ _ _ Shared03.fact320 fact728 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact730 : ¬(BaireSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact303 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact731 : T0Space (sp47) :=
  propLogic31 _ _ fact602 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact732 : T0Space (sp29) :=
  propLogic60 _ _ _ Shared03.fact331 fact731 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact733 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic30 _ _ fact604 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition734 : Nonempty (sp35) := by
  have h1696 : Nonempty ℚ := condition521
  let : Nonempty ℚ := h1696
  have h1695 : Nonempty (sp35) := inferInstance
  exact h1695
private theorem fact735 : ¬(T1Space (sp17)) :=
  have _h1697 : Nonempty (sp35) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1700 : Nonempty (sp35) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact737 : ¬(T2Space (sp17)) :=
  have _h1703 : Nonempty (sp35) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact738 : TopologyByExample.DSpace (sp17) :=
  propLogic31 _ _ fact608 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact739 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic31 _ _ fact609 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact740 : TopologyByExample.SoberSpace (sp17) :=
  propLogic31 _ _ fact610 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ fact611 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic30 _ _ fact612 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic30 _ _ fact613 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic30 _ _ fact614 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact745 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic30 _ _ fact615 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact746 : CompactSpace (sp17) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact747 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic30 _ _ fact617 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact748 : ¬(PrespectralSpace (sp17)) :=
  propLogic30 _ _ fact618 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact749 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic30 _ _ fact619 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic30 _ _ fact621 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1732 : Nonempty (sp35) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact752 : ¬(Finite (sp17)) :=
  propLogic30 _ _ fact625 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact753 : ¬(Countable (sp17)) :=
  propLogic30 _ _ fact627 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact754 : FirstCountableTopology (sp17) :=
  propLogic31 _ _ fact628 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact755 : SecondCountableTopology (sp17) :=
  propLogic31 _ _ fact629 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact756 : ¬(BaireSpace (sp17)) :=
  propLogic30 _ _ fact630 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact757 : T0Space (sp17) :=
  propLogic31 _ _ fact631 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1747 : Nonempty (sp63) := condition671
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact759 : ¬(T2Space (sp47)) :=
  have _h1750 : Nonempty (sp63) := condition671
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact760 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic31 _ _ fact637 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact761 : TopologyByExample.SoberSpace (sp47) :=
  propLogic31 _ _ fact636 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact762 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic30 _ _ fact638 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic30 _ _ fact639 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact764 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic30 _ _ fact640 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact765 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic30 _ _ fact641 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact766 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1765 : Nonempty (sp63) := condition671
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact767 : ¬(Finite (sp47)) :=
  propLogic30 _ _ fact643 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact768 : ¬(BaireSpace (sp47)) :=
  propLogic30 _ _ fact644 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact769 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact754 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact770 : ¬(T1Space (sp43)) :=
  propLogic33 _ _ _ Shared03.fact490 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact771 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic33 _ _ _ Shared03.fact480 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact772 : ¬(T2Space (sp43)) :=
  propLogic33 _ _ _ Shared03.fact491 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact773 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact746 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact774 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact775 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact776 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic37 _ _ _ Shared01.fact737 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact777 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic59 _ _ _ Shared01.fact752 Shared03.fact485 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact778 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact739 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact779 : TopologyByExample.CSpace (sp43) :=
  propLogic59 _ _ _ Shared01.fact741 Shared03.fact468 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact780 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic59 _ _ _ Shared01.fact745 Shared03.fact474 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact781 : ¬(CompactSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact743 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact782 : LocallyCompactSpace (sp43) :=
  propLogic59 _ _ _ Shared01.fact744 Shared03.fact473 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact783 : ¬(PrespectralSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact738 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact784 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic33 _ _ _ Shared03.fact469 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact785 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic33 _ _ _ Shared03.fact482 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact786 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic33 _ _ _ Shared03.fact493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact787 : ¬(Finite (sp43)) :=
  propLogic33 _ _ _ Shared03.fact477 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact788 : ¬(Countable (sp43)) :=
  propLogic37 _ _ _ Shared01.fact736 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact789 : FirstCountableTopology (sp43) :=
  propLogic59 _ _ _ Shared01.fact748 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact790 : SecondCountableTopology (sp43) :=
  propLogic59 _ _ _ Shared01.fact735 Shared03.fact486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact791 : ¬(BaireSpace (sp43)) :=
  propLogic37 _ _ _ Shared01.fact740 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact792 : T0Space (sp43) :=
  propLogic59 _ _ _ Shared01.fact734 Shared03.fact488 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact832 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition794 : Nonempty TopologyByExample.RealScottSpace := by
  have h1823 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1823
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition795 : Nonempty (sp33) := by
  have h1824 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h1824
  have h1825 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1825
  have h1822 : Nonempty (sp33) := inferInstance
  exact h1822
private theorem fact796 : ¬(T1Space (sp16)) :=
  have _h1826 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact797 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1829 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact798 : ¬(T2Space (sp16)) :=
  have _h1832 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact799 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact817 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact800 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact837 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact801 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact830 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact802 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic30 _ _ Shared00.fact801 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact803 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic30 _ _ Shared00.fact825 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact804 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact802 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact805 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact805 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact806 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic31 _ _ Shared00.fact814 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact807 : CompactSpace (sp16) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact808 : LocallyCompactSpace (sp16) :=
  propLogic31 _ _ Shared00.fact823 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact809 : ¬(PrespectralSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact810 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact810 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact806 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact811 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact824 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact812 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1861 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact813 : ¬(Finite (sp16)) :=
  propLogic30 _ _ Shared00.fact818 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact814 : ¬(Countable (sp16)) :=
  propLogic30 _ _ Shared00.fact815 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact815 : FirstCountableTopology (sp16) :=
  propLogic31 _ _ Shared00.fact821 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact816 : SecondCountableTopology (sp16) :=
  propLogic31 _ _ Shared00.fact826 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact817 : ¬(BaireSpace (sp16)) :=
  propLogic30 _ _ Shared00.fact804 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact818 : T0Space (sp16) :=
  propLogic31 _ _ Shared00.fact833 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact819 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(T1Space (sp30)) :=
  propLogic75 _ _ _ Shared02.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : ¬(T2Space (sp30)) :=
  propLogic75 _ _ _ Shared02.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : TopologyByExample.DSpace (sp30) :=
  propLogic74 _ _ _ Shared02.fact730 Shared02.fact559 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact581 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact826 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic75 _ _ _ Shared02.fact534 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact572 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact541 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact547 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact830 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic74 _ _ _ Shared02.fact728 Shared02.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact831 : CompactSpace (sp30) :=
  propLogic74 _ _ _ Shared02.fact724 Shared02.fact552 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact832 : LocallyCompactSpace (sp30) :=
  propLogic74 _ _ _ Shared02.fact727 Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact833 : ¬(PrespectralSpace (sp30)) :=
  propLogic76 _ _ _ Shared02.fact712 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact834 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic76 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic76 _ _ _ Shared02.fact1048 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact584 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact837 : ¬(Finite (sp30)) :=
  propLogic75 _ _ _ Shared02.fact563 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact838 : ¬(Countable (sp30)) :=
  propLogic76 _ _ _ Shared02.fact1046 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact839 : FirstCountableTopology (sp30) :=
  propLogic74 _ _ _ Shared02.fact733 Shared02.fact566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact840 : SecondCountableTopology (sp30) :=
  propLogic74 _ _ _ Shared02.fact732 Shared02.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact841 : ¬(BaireSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact842 : T0Space (sp30) :=
  propLogic74 _ _ _ Shared02.fact743 Shared02.fact577 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact843 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic30 _ _ fact769 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition844 : Nonempty (sp43) := by
  have h1927 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h1927
  have h1926 : Nonempty (sp43) := inferInstance
  exact h1926
private theorem fact845 : ¬(T1Space (sp22)) :=
  have _h1928 : Nonempty (sp43) := condition844
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact846 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1931 : Nonempty (sp43) := condition844
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact847 : ¬(T2Space (sp22)) :=
  have _h1934 : Nonempty (sp43) := condition844
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact848 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic30 _ _ fact773 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact849 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic30 _ _ fact774 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact850 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic30 _ _ fact775 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact851 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ fact776 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact852 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic31 _ _ fact777 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact853 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic30 _ _ fact778 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact854 : TopologyByExample.CSpace (sp22) :=
  propLogic31 _ _ fact779 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact855 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic31 _ _ fact780 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact856 : CompactSpace (sp22) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact857 : LocallyCompactSpace (sp22) :=
  propLogic31 _ _ fact782 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact858 : ¬(PrespectralSpace (sp22)) :=
  propLogic30 _ _ fact783 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact859 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic30 _ _ fact784 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic30 _ _ fact785 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1963 : Nonempty (sp43) := condition844
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact862 : ¬(Finite (sp22)) :=
  propLogic30 _ _ fact787 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact863 : ¬(Countable (sp22)) :=
  propLogic30 _ _ fact788 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact864 : FirstCountableTopology (sp22) :=
  propLogic31 _ _ fact789 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact865 : SecondCountableTopology (sp22) :=
  propLogic31 _ _ fact790 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact866 : ¬(BaireSpace (sp22)) :=
  propLogic30 _ _ fact791 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact867 : T0Space (sp22) :=
  propLogic31 _ _ fact792 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact868 : TopologyByExample.TDSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact67 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty TopologyByExample.ErdosSpace := by
  have h1980 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h1980
private theorem fact870 : ¬(T1Space (sp59)) :=
  have _h1981 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h1982 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1985 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h1986 : Nonempty Prop := condition213
  propLogic39 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact872 : ¬(T2Space (sp59)) :=
  have _h1989 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h1990 : Nonempty Prop := condition213
  propLogic33 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact873 : TopologyByExample.DSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact63 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact874 : TopologyByExample.WellFilteredSpace (sp59) :=
  have _h1995 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h1996 : Nonempty Prop := condition213
  propLogic126 _ _ _ _ _ Shared01.fact70 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact875 : TopologyByExample.SoberSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact60 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact876 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2001 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2002 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact45 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2005 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2006 : Nonempty Prop := condition213
  propLogic40 _ _ _ _ _ Shared01.fact68 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2009 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2010 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact48 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2013 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2014 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact57 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact880 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h2017 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2018 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact61 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact881 : ¬(CompactSpace (sp59)) :=
  have _h2021 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2022 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact59 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact882 : ¬(LocallyCompactSpace (sp59)) :=
  have _h2025 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2026 : Nonempty Prop := condition213
  propLogic99 _ _ _ Shared01.fact56 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact883 : ¬(PrespectralSpace (sp59)) :=
  have _h2029 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2030 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact47 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact884 : TopologyByExample.CoherentSpace (sp59) :=
  have _h2033 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2034 : Nonempty Prop := condition213
  propLogic127 _ _ _ _ _ Shared01.fact58 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2037 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2038 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact66 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2041 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2042 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact43 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact887 : ¬(Finite (sp59)) :=
  have _h2045 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2046 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact64 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact888 : ¬(Countable (sp59)) :=
  have _h2049 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2050 : Nonempty Prop := condition213
  propLogic37 _ _ _ Shared01.fact62 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact889 : FirstCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared01.fact65 fact460 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact890 : SecondCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared01.fact52 fact459 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact891 : ¬(BaireSpace (sp59)) :=
  have _h2057 : Nonempty TopologyByExample.ErdosSpace := condition869
  have _h2058 : Nonempty Prop := condition213
  propLogic58 _ _ _ _ _ _ _ Shared01.fact51 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact892 : T0Space (sp59) :=
  propLogic29 _ _ _ Shared01.fact69 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact893 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact754 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact894 : ¬(T1Space (sp50)) :=
  have _h2065 : Nonempty TopologyByExample.RealScottSpace := condition794
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2068 : Nonempty TopologyByExample.RealScottSpace := condition794
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact896 : ¬(T2Space (sp50)) :=
  have _h2071 : Nonempty TopologyByExample.RealScottSpace := condition794
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact897 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact746 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact898 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact749 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact899 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact753 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic62 _ _ Shared01.fact737 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact901 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic63 _ _ Shared01.fact752 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact739 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact903 : TopologyByExample.CSpace (sp50) :=
  propLogic63 _ _ Shared01.fact741 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact904 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic63 _ _ Shared01.fact745 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact905 : CompactSpace (sp50) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact906 : LocallyCompactSpace (sp50) :=
  propLogic63 _ _ Shared01.fact744 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact907 : ¬(PrespectralSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact738 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic63 _ _ Shared01.fact742 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact751 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2100 : Nonempty TopologyByExample.RealScottSpace := condition794
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact911 : ¬(Finite (sp50)) :=
  propLogic62 _ _ Shared01.fact747 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact912 : ¬(Countable (sp50)) :=
  propLogic62 _ _ Shared01.fact736 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact913 : FirstCountableTopology (sp50) :=
  propLogic63 _ _ Shared01.fact748 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact914 : SecondCountableTopology (sp50) :=
  propLogic63 _ _ Shared01.fact735 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact915 : ¬(BaireSpace (sp50)) :=
  propLogic62 _ _ Shared01.fact740 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact916 : T0Space (sp50) :=
  propLogic63 _ _ Shared01.fact734 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact917 : T1Space (ℕ → ℚ) :=
  propLogic63 _ _ Shared02.fact336 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact918 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact919 : T2Space (ℕ → ℚ) :=
  propLogic63 _ _ Shared02.fact327 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact920 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact921 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact922 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact923 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact919 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact924 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact925 : ¬(Subsingleton ℚ) :=
  have _h2133 : Nonempty ℚ := condition521
  propLogic3 _ _ fact924 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact926 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ Shared02.fact324 fact925 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact927 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic11 _ _ _ Shared02.fact327 fact926 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact928 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic88 _ _ _ fact927 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact929 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact930 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic11 _ _ _ fact918 fact929 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact931 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared02.fact347 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact932 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact931 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact933 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact934 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact933 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact935 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact923 fact932 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact936 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic62 _ _ Shared02.fact347 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact937 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact932 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact938 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact920 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact940 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic63 _ _ Shared01.fact733 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact941 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact936 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact942 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared02.fact347 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact943 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact942 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact944 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic63 _ _ Shared02.fact345 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact945 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic63 _ _ Shared02.fact823 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact946 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic50 _ _ _ _ Shared02.fact324 Shared02.fact336 fact924 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact947 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic38 _ _ fact946 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition948 : Nonempty (ℕ → ℚ) := by
  have h2176 : Nonempty (ℕ → ℚ) := inferInstance
  exact h2176
private theorem fact949 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h2177 : Nonempty (ℕ → ℚ) := condition948
  propLogic0 _ _ fact947 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact950 : T0Space (ℕ → ℚ) :=
  propLogic63 _ _ Shared02.fact352 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact951 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic37 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact952 : ¬(T1Space (sp14)) :=
  propLogic37 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact953 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic37 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact954 : ¬(T2Space (sp14)) :=
  propLogic37 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact955 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic44 _ _ _ Shared03.fact966 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact956 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic33 _ _ _ fact955 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact957 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic44 _ _ _ Shared03.fact980 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact958 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic33 _ _ _ fact957 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact959 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic44 _ _ _ Shared03.fact981 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact960 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic33 _ _ _ fact959 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic37 _ _ _ Shared03.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact962 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact822 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic33 _ _ _ fact962 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact802 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact965 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic33 _ _ _ fact964 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact966 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact804 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic33 _ _ _ fact966 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact968 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact813 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact969 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic33 _ _ _ fact968 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact970 : CompactSpace (sp41) :=
  propLogic60 _ _ _ Shared03.fact957 Shared02.fact808 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact971 : CompactSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact528 fact970 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact972 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact818 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact973 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic33 _ _ _ fact972 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact974 : ¬(PrespectralSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact810 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact975 : ¬(PrespectralSpace (sp14)) :=
  propLogic33 _ _ _ fact974 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact976 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic60 _ _ _ Shared03.fact955 Shared02.fact807 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact977 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic59 _ _ _ Shared03.fact405 fact976 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact978 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic47 _ _ _ Shared02.fact819 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic33 _ _ _ fact978 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic37 _ _ _ Shared03.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact981 : ¬(Finite (sp14)) :=
  propLogic37 _ _ _ Shared03.fact970 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact982 : Countable (sp41) :=
  propLogic60 _ _ _ Shared03.fact964 Shared02.fact814 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact983 : Countable (sp14) :=
  propLogic59 _ _ _ Shared03.fact419 fact982 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact984 : FirstCountableTopology (sp41) :=
  propLogic60 _ _ _ Shared03.fact968 Shared02.fact817 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact985 : FirstCountableTopology (sp14) :=
  propLogic59 _ _ _ Shared03.fact559 fact984 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact986 : SecondCountableTopology (sp41) :=
  propLogic60 _ _ _ Shared03.fact977 Shared02.fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact987 : SecondCountableTopology (sp14) :=
  propLogic59 _ _ _ Shared03.fact558 fact986 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact988 : ¬(BaireSpace (sp41)) :=
  propLogic44 _ _ _ Shared03.fact950 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact989 : ¬(BaireSpace (sp14)) :=
  propLogic33 _ _ _ fact988 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact990 : T0Space (sp41) :=
  propLogic60 _ _ _ Shared03.fact979 Shared02.fact827 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact991 : T0Space (sp14) :=
  propLogic59 _ _ _ Shared03.fact454 fact990 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact992 : TopologyByExample.TDSpace (sp41) :=
  propLogic60 _ _ _ Shared02.fact444 Shared02.fact826 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact993 : ¬(T1Space (sp41)) :=
  propLogic44 _ _ _ Shared02.fact629 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact994 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact995 : ¬(T2Space (sp41)) :=
  propLogic44 _ _ _ Shared02.fact792 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact996 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic47 _ _ _ Shared02.fact799 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact997 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic44 _ _ _ Shared02.fact796 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact998 : ¬(Finite (sp41)) :=
  propLogic44 _ _ _ Shared02.fact777 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact999 : ¬(T1Space (sp28)) :=
  propLogic75 _ _ _ Shared02.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic75 _ _ _ Shared02.fact568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(T2Space (sp28)) :=
  propLogic75 _ _ _ Shared02.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic75 _ _ _ Shared02.fact584 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(BaireSpace (sp28)) :=
  propLogic75 _ _ _ Shared02.fact546 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic44 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1005 : ¬(T1Space (sp37)) :=
  propLogic44 _ _ _ Shared03.fact985 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1006 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic44 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1007 : ¬(T2Space (sp37)) :=
  propLogic44 _ _ _ Shared03.fact987 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1008 : TopologyByExample.DSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact423 Shared02.fact816 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1009 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact461 Shared02.fact829 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1010 : TopologyByExample.SoberSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact460 Shared02.fact825 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1011 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic44 _ _ _ Shared03.fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1012 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact822 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1013 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact802 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1014 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact804 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1015 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact813 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1016 : CompactSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact528 Shared02.fact808 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1017 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact818 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1018 : ¬(PrespectralSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact810 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1019 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic60 _ _ _ Shared03.fact405 Shared02.fact807 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact819 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1021 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic44 _ _ _ Shared03.fact991 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1022 : ¬(Finite (sp37)) :=
  propLogic44 _ _ _ Shared03.fact970 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1023 : Countable (sp37) :=
  propLogic60 _ _ _ Shared03.fact419 Shared02.fact814 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1024 : FirstCountableTopology (sp37) :=
  propLogic60 _ _ _ Shared03.fact559 Shared02.fact817 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1025 : SecondCountableTopology (sp37) :=
  propLogic60 _ _ _ Shared03.fact558 Shared02.fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1026 : ¬(BaireSpace (sp37)) :=
  propLogic47 _ _ _ Shared02.fact803 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1027 : T0Space (sp37) :=
  propLogic60 _ _ _ Shared03.fact454 Shared02.fact827 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1028 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic30 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1029 : Nonempty (sp21) := by
  have h2339 : Nonempty TopologyByExample.RealScottSpace := condition794
  let : Nonempty TopologyByExample.RealScottSpace := h2339
  have h2338 : Nonempty (sp21) := inferInstance
  exact h2338
private theorem fact1030 : ¬(T1Space (sp3)) :=
  have _h2340 : Nonempty (sp21) := condition1029
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact1031 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2343 : Nonempty (sp21) := condition1029
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact1032 : ¬(T2Space (sp3)) :=
  have _h2346 : Nonempty (sp21) := condition1029
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact1033 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic30 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1034 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic30 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1035 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic30 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1036 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1037 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1038 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic30 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1039 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic30 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1040 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic31 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1041 : ¬(CompactSpace (sp3)) :=
  propLogic30 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1042 : LocallyCompactSpace (sp3) :=
  propLogic31 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1043 : ¬(PrespectralSpace (sp3)) :=
  propLogic30 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1044 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic30 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1045 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic30 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1046 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2375 : Nonempty (sp21) := condition1029
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact1047 : ¬(Finite (sp3)) :=
  propLogic30 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1048 : ¬(Countable (sp3)) :=
  propLogic30 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1049 : ¬(FirstCountableTopology (sp3)) :=
  propLogic30 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1050 : ¬(SecondCountableTopology (sp3)) :=
  propLogic30 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1051 : BaireSpace (sp3) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1052 : T0Space (sp3) :=
  propLogic31 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1053 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact544 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1054 : ¬(T1Space (sp10)) :=
  propLogic75 _ _ _ Shared00.fact547 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1055 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact538 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1056 : ¬(T2Space (sp10)) :=
  propLogic75 _ _ _ Shared00.fact549 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1057 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1058 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact550 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1059 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact542 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1060 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic75 _ _ _ Shared00.fact512 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1061 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact540 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1062 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact515 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1063 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact522 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1064 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic74 _ _ _ Shared02.fact728 Shared00.fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1065 : CompactSpace (sp10) :=
  propLogic74 _ _ _ Shared02.fact724 Shared00.fact526 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1066 : LocallyCompactSpace (sp10) :=
  propLogic74 _ _ _ Shared02.fact727 Shared00.fact539 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1067 : ¬(PrespectralSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact712 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1068 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1069 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic76 _ _ _ Shared02.fact1048 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1070 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic75 _ _ _ Shared00.fact557 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1071 : ¬(Finite (sp10)) :=
  propLogic75 _ _ _ Shared00.fact535 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1072 : ¬(Countable (sp10)) :=
  propLogic75 _ _ _ Shared00.fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1073 : ¬(FirstCountableTopology (sp10)) :=
  propLogic75 _ _ _ Shared00.fact536 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1074 : ¬(SecondCountableTopology (sp10)) :=
  propLogic75 _ _ _ Shared00.fact541 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1075 : BaireSpace (sp10) :=
  propLogic74 _ _ _ Shared02.fact715 Shared00.fact521 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1076 : T0Space (sp10) :=
  propLogic74 _ _ _ Shared02.fact743 Shared00.fact546 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp32)))
private theorem fact1077 : CompactSpace (sp52) :=
  propLogic29 _ _ _ Shared02.fact724 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1078 : TopologyByExample.TDSpace (sp7) :=
  propLogic74 _ _ _ Shared01.fact1082 Shared00.fact500 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : ¬(T1Space (sp7)) :=
  propLogic75 _ _ _ Shared00.fact504 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1080 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : ¬(T2Space (sp7)) :=
  propLogic75 _ _ _ Shared00.fact506 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact507 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1084 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact497 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1085 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic75 _ _ _ Shared00.fact450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1086 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact490 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1087 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1088 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact460 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1089 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic74 _ _ _ Shared01.fact1096 Shared00.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1090 : ¬(CompactSpace (sp7)) :=
  propLogic76 _ _ _ Shared01.fact1089 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1091 : LocallyCompactSpace (sp7) :=
  propLogic74 _ _ _ Shared01.fact1094 Shared00.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1092 : PrespectralSpace (sp7) :=
  propLogic74 _ _ _ Shared01.fact1095 Shared00.fact468 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1093 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact462 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1094 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact488 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1095 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic75 _ _ _ Shared00.fact508 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1096 : ¬(Finite (sp7)) :=
  propLogic75 _ _ _ Shared00.fact479 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1097 : ¬(Countable (sp7)) :=
  propLogic75 _ _ _ Shared00.fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1098 : ¬(FirstCountableTopology (sp7)) :=
  propLogic76 _ _ _ Shared01.fact1077 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1099 : ¬(SecondCountableTopology (sp7)) :=
  propLogic75 _ _ _ Shared00.fact493 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1100 : BaireSpace (sp7) :=
  propLogic74 _ _ _ Shared01.fact1086 Shared00.fact459 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1101 : T0Space (sp7) :=
  propLogic74 _ _ _ Shared01.fact1104 Shared00.fact502 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1102 : TopologyByExample.TDSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1082 Shared03.fact380 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1103 : T1Space (sp36) :=
  propLogic29 _ _ _ Shared01.fact1081 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1104 : Nonempty TopologyByExample.ThomasPlank := by
  have h2492 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h2492
private theorem fact1105 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2493 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2494 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic39 _ _ _ Shared03.fact748 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1106 : ¬(T2Space (sp36)) :=
  have _h2497 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2498 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact755 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1107 : TopologyByExample.DSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1100 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1108 : TopologyByExample.SoberSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1103 Shared03.fact546 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1109 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic2 _ _ fact1108 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp36)))
private theorem fact1110 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h2507 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2508 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact340 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h2511 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2512 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic41 _ _ _ _ _ Shared03.fact373 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1112 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h2515 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2516 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact345 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1113 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h2519 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2520 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact344 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1114 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1096 Shared03.fact555 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1115 : ¬(CompactSpace (sp36)) :=
  have _h2525 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2526 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic37 _ _ _ Shared01.fact1089 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1116 : LocallyCompactSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1094 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : PrespectralSpace (sp36) :=
  propLogic29 _ _ _ Shared01.fact1095 Shared03.fact544 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1118 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h2533 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2534 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic53 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h2537 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2538 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact370 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1120 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2541 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2542 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact338 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1121 : ¬(Finite (sp36)) :=
  have _h2545 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2546 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact361 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1122 : ¬(Countable (sp36)) :=
  have _h2549 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2550 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic33 _ _ _ Shared03.fact355 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1123 : ¬(FirstCountableTopology (sp36)) :=
  have _h2553 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic38 _ _ Shared01.fact1077 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1124 : ¬(SecondCountableTopology (sp36)) :=
  have _h2556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic38 _ _ Shared01.fact1102 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1125 : BaireSpace (sp36) :=
  have _h2559 : Nonempty TopologyByExample.ThomasPlank := condition1104
  have _h2560 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic54 _ _ _ _ _ _ _ Shared01.fact1086 Shared03.fact545 Shared03.fact547 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1126 : T0Space (sp36) :=
  propLogic29 _ _ _ Shared01.fact1104 Shared03.fact383 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1127 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic76 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1128 : ¬(T1Space (sp6)) :=
  propLogic75 _ _ _ Shared00.fact504 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1129 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact485 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1130 : ¬(T2Space (sp6)) :=
  propLogic75 _ _ _ Shared00.fact506 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1131 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1132 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact507 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1133 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact497 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1134 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic75 _ _ _ Shared00.fact450 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1135 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact490 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1136 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact453 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1137 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact460 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1138 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic74 _ _ _ Shared03.fact696 Shared00.fact473 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1139 : CompactSpace (sp6) :=
  propLogic74 _ _ _ Shared03.fact693 Shared00.fact465 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1140 : LocallyCompactSpace (sp6) :=
  propLogic74 _ _ _ Shared03.fact686 Shared00.fact486 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1141 : PrespectralSpace (sp6) :=
  propLogic74 _ _ _ Shared03.fact685 Shared00.fact468 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1142 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact462 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1143 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact488 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1144 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic75 _ _ _ Shared00.fact508 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1145 : ¬(Finite (sp6)) :=
  propLogic75 _ _ _ Shared00.fact479 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1146 : ¬(Countable (sp6)) :=
  propLogic75 _ _ _ Shared00.fact475 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1147 : ¬(FirstCountableTopology (sp6)) :=
  propLogic76 _ _ _ Shared03.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1148 : ¬(SecondCountableTopology (sp6)) :=
  propLogic75 _ _ _ Shared00.fact493 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1149 : BaireSpace (sp6) :=
  propLogic74 _ _ _ Shared03.fact810 Shared00.fact459 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1150 : T0Space (sp6) :=
  propLogic74 _ _ _ Shared03.fact699 Shared00.fact502 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1151 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2613 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2613
private theorem fact1152 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2614 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2615 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared03.fact807 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2618 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2619 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic49 _ _ _ _ _ Shared03.fact815 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2622 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2623 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared03.fact809 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2626 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2627 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared03.fact808 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1156 : CompactSpace (sp46) :=
  propLogic28 _ _ _ Shared03.fact470 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1157 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h2632 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2633 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic44 _ _ _ Shared03.fact482 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1158 : ¬(Finite (sp46)) :=
  have _h2636 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2637 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic44 _ _ _ Shared03.fact477 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1159 : ¬(Countable (sp46)) :=
  have _h2640 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  have _h2641 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic47 _ _ _ Shared03.fact812 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1160 : ¬(SecondCountableTopology (sp46)) :=
  have _h2644 : Nonempty TopologyByExample.PosetTwoZeros := condition1151
  propLogic38 _ _ Shared03.fact816 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1161 : TopologyByExample.TDSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1082 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1162 : ¬(T1Space (sp53)) :=
  have _h2649 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1163 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2652 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1164 : ¬(T2Space (sp53)) :=
  have _h2655 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1165 : TopologyByExample.DSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1100 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1166 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ Shared01.fact1080 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1167 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic2 _ _ fact1166 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1168 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic63 _ _ fact1167 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1169 : TopologyByExample.SoberSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1103 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1170 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic38 _ _ Shared01.fact1078 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1171 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic97 _ _ _ Shared01.fact1101 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1172 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic62 _ _ Shared01.fact1084 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1173 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic62 _ _ Shared01.fact1083 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1174 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1096 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1175 : ¬(CompactSpace (sp53)) :=
  propLogic62 _ _ Shared01.fact1089 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1176 : LocallyCompactSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1094 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1177 : PrespectralSpace (sp53) :=
  propLogic63 _ _ Shared01.fact1095 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1178 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic1 _ _ fact1166 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1179 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic63 _ _ fact1178 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic3 _ _ Shared01.fact1089 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1181 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic62 _ _ fact1180 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1182 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2692 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1183 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared01.fact1102 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1184 : ¬(Finite (sp53)) :=
  propLogic62 _ _ fact1183 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1185 : ¬(Countable (sp53)) :=
  propLogic62 _ _ Shared01.fact1099 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1186 : ¬(FirstCountableTopology (sp53)) :=
  propLogic62 _ _ Shared01.fact1077 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1187 : ¬(SecondCountableTopology (sp53)) :=
  propLogic62 _ _ Shared01.fact1102 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1188 : BaireSpace (sp53) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1189 : T0Space (sp53) :=
  propLogic63 _ _ Shared01.fact1104 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1190 : TopologyByExample.TDSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1082 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1191 : ¬(T1Space (sp54)) :=
  have _h2711 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1192 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2714 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1193 : ¬(T2Space (sp54)) :=
  have _h2717 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1194 : TopologyByExample.DSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1100 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1195 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic63 _ _ fact1167 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1196 : TopologyByExample.SoberSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1103 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1197 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic62 _ _ Shared01.fact1078 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1198 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic62 _ _ Shared01.fact1101 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1199 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic62 _ _ Shared01.fact1084 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1200 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic62 _ _ Shared01.fact1083 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1201 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1096 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1202 : CompactSpace (sp54) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1203 : LocallyCompactSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1094 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1204 : PrespectralSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1095 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1205 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic63 _ _ fact1178 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1206 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic62 _ _ fact1180 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1207 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2746 : Nonempty TopologyByExample.ThomasPlank := condition1104
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1208 : ¬(Finite (sp54)) :=
  propLogic62 _ _ fact1183 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1209 : ¬(Countable (sp54)) :=
  propLogic62 _ _ Shared01.fact1099 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1210 : ¬(FirstCountableTopology (sp54)) :=
  propLogic62 _ _ Shared01.fact1077 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1211 : ¬(SecondCountableTopology (sp54)) :=
  propLogic62 _ _ Shared01.fact1102 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1212 : BaireSpace (sp54) :=
  propLogic63 _ _ Shared01.fact1086 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1213 : T0Space (sp54) :=
  propLogic63 _ _ Shared01.fact1104 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1214 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic30 _ _ fact569 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1215 : ¬(T1Space (sp4)) :=
  have _h2763 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1216 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2766 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1217 : ¬(T2Space (sp4)) :=
  have _h2769 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1218 : TopologyByExample.DSpace (sp4) :=
  propLogic31 _ _ fact574 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1219 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic30 _ _ fact575 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1220 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic30 _ _ fact576 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic95 _ _ fact577 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1222 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic96 _ _ _ fact578 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1223 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic30 _ _ fact579 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1224 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic30 _ _ fact580 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1225 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic30 _ _ fact582 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1226 : ¬(CompactSpace (sp4)) :=
  propLogic30 _ _ fact584 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1227 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic30 _ _ fact586 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1228 : ¬(PrespectralSpace (sp4)) :=
  propLogic30 _ _ fact588 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1229 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic30 _ _ fact590 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic30 _ _ fact592 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2798 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1232 : ¬(Finite (sp4)) :=
  propLogic30 _ _ fact594 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1233 : ¬(Countable (sp4)) :=
  propLogic30 _ _ fact596 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1234 : FirstCountableTopology (sp4) :=
  propLogic31 _ _ fact598 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1235 : SecondCountableTopology (sp4) :=
  propLogic31 _ _ fact600 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1236 : BaireSpace (sp4) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1237 : T0Space (sp4) :=
  propLogic31 _ _ fact603 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1238 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic62 _ _ fact670 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1239 : ¬(T1Space (sp0)) :=
  propLogic3 _ _ fact1238 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1240 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic62 _ _ fact687 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic3 _ _ fact1240 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1242 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1243 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2825 : Nonempty (sp25) := condition672
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1244 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic38 _ _ fact1243 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1245 : ¬(T2Space (sp0)) :=
  propLogic22 _ _ _ fact1242 fact1244 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1246 : TopologyByExample.DSpace (sp0) :=
  propLogic63 _ _ fact676 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1247 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic62 _ _ fact677 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1248 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic62 _ _ fact678 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1249 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic38 _ _ fact679 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1250 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact680 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1251 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic62 _ _ fact681 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1252 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic62 _ _ fact682 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1253 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic62 _ _ fact683 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1254 : CompactSpace (sp0) :=
  propLogic63 _ _ fact684 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1255 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic62 _ _ fact685 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1256 : ¬(PrespectralSpace (sp0)) :=
  propLogic62 _ _ fact686 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1257 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic62 _ _ fact688 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1258 : PreconnectedSpace (sp0) :=
  propLogic1 _ _ fact1242 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1259 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1257 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1260 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic12 _ _ _ fact1258 fact1259 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1261 : ¬(Finite (sp0)) :=
  propLogic62 _ _ fact690 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1262 : ¬(Countable (sp0)) :=
  propLogic62 _ _ fact691 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1263 : FirstCountableTopology (sp0) :=
  propLogic63 _ _ fact692 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1264 : SecondCountableTopology (sp0) :=
  propLogic63 _ _ fact693 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1265 : BaireSpace (sp0) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1266 : T0Space (sp0) :=
  propLogic63 _ _ fact695 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1267 : TopologyByExample.TDSpace (sp8) :=
  propLogic31 _ _ fact697 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1268 : Nonempty (CofiniteTopology ℕ) := by
  have h2876 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2876
  have h2875 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2876
    exact (inferInstance))
  exact h2875
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1269 : Nonempty (sp29) := by
  have h2877 : Nonempty (CofiniteTopology ℕ) := condition1268
  let : Nonempty (CofiniteTopology ℕ) := h2877
  have h2874 : Nonempty (sp29) := inferInstance
  exact h2874
private theorem fact1270 : ¬(T1Space (sp8)) :=
  have _h2878 : Nonempty (sp29) := condition1269
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2881 : Nonempty (sp29) := condition1269
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1272 : ¬(T2Space (sp8)) :=
  have _h2884 : Nonempty (sp29) := condition1269
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1273 : TopologyByExample.DSpace (sp8) :=
  propLogic31 _ _ fact703 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic30 _ _ fact704 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1275 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ fact705 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic95 _ _ fact706 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1277 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic96 _ _ _ fact707 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic30 _ _ fact708 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic30 _ _ fact709 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1280 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic30 _ _ fact711 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1281 : CompactSpace (sp8) :=
  propLogic31 _ _ fact713 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1282 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic30 _ _ fact715 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1283 : ¬(PrespectralSpace (sp8)) :=
  propLogic30 _ _ fact717 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic30 _ _ fact719 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic30 _ _ fact721 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2913 : Nonempty (sp29) := condition1269
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1287 : ¬(Finite (sp8)) :=
  propLogic30 _ _ fact723 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1288 : ¬(Countable (sp8)) :=
  propLogic30 _ _ fact725 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1289 : FirstCountableTopology (sp8) :=
  propLogic31 _ _ fact727 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1290 : SecondCountableTopology (sp8) :=
  propLogic31 _ _ fact729 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1291 : BaireSpace (sp8) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1292 : T0Space (sp8) :=
  propLogic31 _ _ fact732 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1293 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact832 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1294 : ¬(T1Space (sp12)) :=
  have _h2930 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2933 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1296 : ¬(T2Space (sp12)) :=
  have _h2936 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1297 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact817 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact837 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact830 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ Shared00.fact801 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ Shared00.fact825 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact802 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact805 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic31 _ _ Shared00.fact814 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1305 : ¬(CompactSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact808 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1306 : LocallyCompactSpace (sp12) :=
  propLogic31 _ _ Shared00.fact823 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1307 : ¬(PrespectralSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact810 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact806 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic30 _ _ Shared00.fact824 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2965 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1311 : ¬(Finite (sp12)) :=
  propLogic30 _ _ Shared00.fact818 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1312 : ¬(Countable (sp12)) :=
  propLogic30 _ _ Shared00.fact815 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1313 : FirstCountableTopology (sp12) :=
  propLogic31 _ _ Shared00.fact821 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1314 : SecondCountableTopology (sp12) :=
  propLogic31 _ _ Shared00.fact826 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1315 : BaireSpace (sp12) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1316 : T0Space (sp12) :=
  propLogic31 _ _ Shared00.fact833 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic62 _ _ fact793 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic62 _ _ fact799 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1319 : ¬(T1Space (sp1)) :=
  propLogic3 _ _ fact1318 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1320 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic62 _ _ fact810 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1321 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic3 _ _ fact1320 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1322 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1323 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h2994 : Nonempty (sp33) := condition795
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1324 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic38 _ _ fact1323 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1325 : ¬(T2Space (sp1)) :=
  propLogic22 _ _ _ fact1322 fact1324 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1326 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic62 _ _ fact800 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1327 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic62 _ _ fact801 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1328 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic38 _ _ fact802 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1329 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact803 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1330 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic62 _ _ fact804 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1331 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic62 _ _ fact805 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1332 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic63 _ _ fact806 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1333 : CompactSpace (sp1) :=
  propLogic63 _ _ fact807 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1334 : LocallyCompactSpace (sp1) :=
  propLogic63 _ _ fact808 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1335 : ¬(PrespectralSpace (sp1)) :=
  propLogic62 _ _ fact809 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1336 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic62 _ _ fact811 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1337 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic22 _ _ _ fact1334 fact1335 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1338 : ¬(Finite (sp1)) :=
  propLogic62 _ _ fact813 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1339 : ¬(Countable (sp1)) :=
  propLogic62 _ _ fact814 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1340 : FirstCountableTopology (sp1) :=
  propLogic63 _ _ fact815 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1341 : SecondCountableTopology (sp1) :=
  propLogic63 _ _ fact816 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1342 : BaireSpace (sp1) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1343 : T0Space (sp1) :=
  propLogic63 _ _ fact818 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1344 : TopologyByExample.TDSpace (sp26) :=
  propLogic31 _ _ Shared00.fact860 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1345 : Nonempty (sp51) := by
  have h3038 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h3038
  have h3039 : Nonempty TopologyByExample.NatUpperSpace := condition556
  let : Nonempty TopologyByExample.NatUpperSpace := h3039
  have h3037 : Nonempty (sp51) := inferInstance
  exact h3037
private theorem fact1346 : ¬(T1Space (sp26)) :=
  have _h3040 : Nonempty (sp51) := condition1345
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1347 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h3043 : Nonempty (sp51) := condition1345
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1348 : ¬(T2Space (sp26)) :=
  have _h3046 : Nonempty (sp51) := condition1345
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1349 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact852 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1350 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact864 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1351 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact859 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1352 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic95 _ _ Shared00.fact839 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1353 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic96 _ _ _ Shared00.fact858 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1354 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact840 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1355 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact843 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1356 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic31 _ _ Shared00.fact850 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1357 : CompactSpace (sp26) :=
  propLogic31 _ _ Shared00.fact846 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1358 : LocallyCompactSpace (sp26) :=
  propLogic31 _ _ Shared00.fact857 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1359 : ¬(PrespectralSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact847 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1360 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic30 _ _ Shared00.fact844 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1361 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic30 _ _ fact557 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1362 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h3075 : Nonempty (sp51) := condition1345
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1363 : ¬(Finite (sp26)) :=
  propLogic30 _ _ fact561 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1364 : ¬(Countable (sp26)) :=
  propLogic30 _ _ Shared00.fact851 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1365 : FirstCountableTopology (sp26) :=
  propLogic31 _ _ Shared00.fact855 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1366 : SecondCountableTopology (sp26) :=
  propLogic31 _ _ fact565 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1367 : BaireSpace (sp26) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1368 : T0Space (sp26) :=
  propLogic31 _ _ Shared00.fact861 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1369 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic30 _ _ fact819 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1370 : Nonempty (sp30) := by
  have h3093 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h3093
  have h3092 : Nonempty (sp30) := inferInstance
  exact h3092
private theorem fact1371 : ¬(T1Space (sp9)) :=
  have _h3094 : Nonempty (sp30) := condition1370
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3097 : Nonempty (sp30) := condition1370
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1373 : ¬(T2Space (sp9)) :=
  have _h3100 : Nonempty (sp30) := condition1370
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1374 : TopologyByExample.DSpace (sp9) :=
  propLogic31 _ _ fact823 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic30 _ _ fact824 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic30 _ _ fact825 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic95 _ _ fact826 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic96 _ _ _ fact827 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic30 _ _ fact828 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic30 _ _ fact829 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1381 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic31 _ _ fact830 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1382 : CompactSpace (sp9) :=
  propLogic31 _ _ fact831 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1383 : LocallyCompactSpace (sp9) :=
  propLogic31 _ _ fact832 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1384 : ¬(PrespectralSpace (sp9)) :=
  propLogic30 _ _ fact833 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1385 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic30 _ _ fact834 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic30 _ _ fact835 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1387 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3129 : Nonempty (sp30) := condition1370
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1388 : ¬(Finite (sp9)) :=
  propLogic30 _ _ fact837 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1389 : ¬(Countable (sp9)) :=
  propLogic30 _ _ fact838 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1390 : FirstCountableTopology (sp9) :=
  propLogic31 _ _ fact839 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1391 : SecondCountableTopology (sp9) :=
  propLogic31 _ _ fact840 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1392 : BaireSpace (sp9) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1393 : T0Space (sp9) :=
  propLogic31 _ _ fact842 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1394 : TopologyByExample.TDSpace (sp55) :=
  propLogic63 _ _ Shared02.fact718 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1395 : ¬(T1Space (sp55)) :=
  have _h3146 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3149 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1397 : ¬(T2Space (sp55)) :=
  have _h3152 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1398 : TopologyByExample.DSpace (sp55) :=
  propLogic63 _ _ Shared02.fact730 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1399 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic63 _ _ Shared02.fact1050 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1400 : TopologyByExample.SoberSpace (sp55) :=
  propLogic63 _ _ Shared02.fact740 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic62 _ _ Shared02.fact719 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic62 _ _ Shared02.fact737 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic62 _ _ Shared02.fact713 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic62 _ _ Shared02.fact720 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1405 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic63 _ _ Shared02.fact728 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1406 : CompactSpace (sp55) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1407 : LocallyCompactSpace (sp55) :=
  propLogic63 _ _ Shared02.fact727 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1408 : ¬(PrespectralSpace (sp55)) :=
  propLogic62 _ _ Shared02.fact712 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1409 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic62 _ _ Shared02.fact722 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic62 _ _ Shared02.fact1048 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3181 : Nonempty TopologyByExample.Telophase := condition7
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1412 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic36 _ _ _ Shared02.fact1043 Shared02.fact1045 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1413 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic14 _ _ _ Shared02.fact743 fact1412 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1414 : ¬(Finite (sp55)) :=
  propLogic62 _ _ fact1413 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1415 : ¬(Countable (sp55)) :=
  propLogic62 _ _ Shared02.fact1046 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1416 : FirstCountableTopology (sp55) :=
  propLogic63 _ _ Shared02.fact733 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1417 : SecondCountableTopology (sp55) :=
  propLogic63 _ _ Shared02.fact732 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1418 : BaireSpace (sp55) :=
  propLogic63 _ _ Shared02.fact715 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1419 : T0Space (sp55) :=
  propLogic63 _ _ Shared02.fact743 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1420 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic132 _ _ Shared02.fact326 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
private theorem fact1421 : T0Space (sp62) :=
  propLogic35 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
private theorem fact1422 : SecondCountableTopology (sp62) :=
  propLogic1 _ _ Shared02.fact823 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
private theorem fact1423 : ¬(Countable (sp62)) := TopologyByExample.SmythPowerdomain.not_countable
private theorem fact1424 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic56 _ _ _ _ fact1421 fact1422 fact1423 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (sp62)))
private theorem fact1425 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic22 _ _ _ fact1420 fact1424 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp62)))
private theorem fact1426 : ¬(T1Space (sp62)) :=
  propLogic3 _ _ fact1425 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp62)))
private theorem fact1427 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic3 _ _ fact1426 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp62)))
private theorem fact1428 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic0 _ _ fact1427 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1429 : ¬(T2Space (sp62)) :=
  propLogic3 _ _ fact1426 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (sp62)))
private theorem fact1430 : TopologyByExample.SoberSpace (sp62) :=
  propLogic101 _ _ _ Shared02.fact327 Shared01.fact723 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
private theorem fact1431 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic2 _ _ fact1430 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact1432 : TopologyByExample.DSpace (sp62) :=
  propLogic28 _ _ _ fact1421 fact1431 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (sp62)))
private theorem fact1433 : ¬(TopologyByExample.CoreCompactSpace (sp62)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
private theorem fact1434 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic3 _ _ fact1433 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp62)))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic0 _ _ fact1434 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (sp62)))
private theorem fact1436 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic0 _ _ fact1435 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (sp62)))
private theorem fact1437 : ¬(CompactSpace (sp62)) := TopologyByExample.SmythPowerdomain.not_compactSpace
private theorem fact1438 : ¬(PrespectralSpace (sp62)) :=
  propLogic0 _ _ fact1434 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (sp62)))
private theorem fact1439 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic84 _ _ Shared02.fact327 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
private theorem fact1440 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (sp62)))
private theorem fact1441 : ¬(TotallySeparatedSpace (sp62)) :=
  propLogic3 _ _ fact1429 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (sp62)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic5 _ _ _ fact1421 fact1441 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (sp62)))
private theorem fact1443 : ¬(Finite (sp62)) :=
  propLogic3 _ _ fact1437 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (sp62)))
private theorem fact1444 : FirstCountableTopology (sp62) :=
  propLogic1 _ _ fact1422 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (sp62)))
private theorem fact1445 : ¬(BaireSpace (sp62)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
private theorem fact1446 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic62 _ _ fact1425 («conditional_rule.closed-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1447 : Nonempty (sp62) := by
  have h3246 : Nonempty (sp62) := inferInstance
  exact h3246
private theorem fact1448 : ¬(T1Space (sp40)) :=
  have _h3247 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1449 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3250 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1450 : ¬(T2Space (sp40)) :=
  have _h3253 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1451 : TopologyByExample.DSpace (sp40) :=
  propLogic63 _ _ fact1432 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1452 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic63 _ _ fact1431 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1453 : TopologyByExample.SoberSpace (sp40) :=
  propLogic63 _ _ fact1430 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1454 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic38 _ _ fact1424 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1455 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic80 _ _ _ fact1420 fact1432 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1456 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic62 _ _ fact1436 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic62 _ _ fact1435 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1458 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic62 _ _ fact1433 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1459 : ¬(CompactSpace (sp40)) :=
  propLogic62 _ _ fact1437 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1460 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic62 _ _ fact1434 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1461 : ¬(PrespectralSpace (sp40)) :=
  propLogic62 _ _ fact1438 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1462 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic63 _ _ fact1439 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic62 _ _ fact1440 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1464 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3282 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1465 : ¬(Finite (sp40)) :=
  propLogic62 _ _ fact1443 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1466 : ¬(Countable (sp40)) :=
  propLogic62 _ _ fact1423 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1467 : FirstCountableTopology (sp40) :=
  propLogic63 _ _ fact1444 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1468 : SecondCountableTopology (sp40) :=
  propLogic63 _ _ fact1422 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1469 : BaireSpace (sp40) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1470 : T0Space (sp40) :=
  propLogic63 _ _ fact1421 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1471 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic62 _ _ fact1425 («conditional_rule.open-extension-t-d» (X := (sp62)))
private theorem fact1472 : ¬(T1Space (sp44)) :=
  have _h3299 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact1473 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h3302 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact1474 : ¬(T2Space (sp44)) :=
  have _h3305 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact1475 : TopologyByExample.DSpace (sp44) :=
  propLogic63 _ _ fact1432 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact1476 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic63 _ _ fact1431 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact1477 : TopologyByExample.SoberSpace (sp44) :=
  propLogic63 _ _ fact1430 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact1478 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic62 _ _ fact1424 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact1479 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic63 _ _ fact1420 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact1480 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic62 _ _ fact1436 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact1481 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic62 _ _ fact1435 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact1482 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic62 _ _ fact1433 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact1483 : CompactSpace (sp44) :=
  propLogic35 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact1484 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic62 _ _ fact1434 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact1485 : ¬(PrespectralSpace (sp44)) :=
  propLogic62 _ _ fact1438 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact1486 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic63 _ _ fact1439 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact1487 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic62 _ _ fact1440 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact1488 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h3334 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1489 : ¬(Finite (sp44)) :=
  propLogic62 _ _ fact1443 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact1490 : ¬(Countable (sp44)) :=
  propLogic62 _ _ fact1423 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact1491 : FirstCountableTopology (sp44) :=
  propLogic63 _ _ fact1444 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact1492 : SecondCountableTopology (sp44) :=
  propLogic63 _ _ fact1422 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact1493 : ¬(BaireSpace (sp44)) :=
  propLogic62 _ _ fact1445 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact1494 : T0Space (sp44) :=
  propLogic63 _ _ fact1421 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact1495 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic62 _ _ fact1471 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1496 : ¬(T1Space (sp19)) :=
  propLogic3 _ _ fact1495 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp19)))
private theorem fact1497 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp19)) :=
  propLogic3 _ _ fact1496 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (sp19)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp19)))
private theorem fact1499 : TopologyByExample.PathPreconnectedSpace (sp19) :=
  propLogic35 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1500 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3361 : Nonempty (sp62) := condition1447
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1501 : ¬(TopologyByExample.ArcConnectedSpace (sp19)) :=
  propLogic38 _ _ fact1500 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1502 : ¬(T2Space (sp19)) :=
  propLogic22 _ _ _ fact1499 fact1501 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp19)))
private theorem fact1503 : TopologyByExample.DSpace (sp19) :=
  propLogic63 _ _ fact1475 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1504 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic63 _ _ fact1476 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1505 : TopologyByExample.SoberSpace (sp19) :=
  propLogic63 _ _ fact1477 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic38 _ _ fact1478 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1507 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic80 _ _ _ fact1479 fact1475 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic62 _ _ fact1480 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic62 _ _ fact1481 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1510 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic62 _ _ fact1482 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1511 : CompactSpace (sp19) :=
  propLogic63 _ _ fact1483 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1512 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic62 _ _ fact1484 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1513 : ¬(PrespectralSpace (sp19)) :=
  propLogic62 _ _ fact1485 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic63 _ _ fact1486 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic62 _ _ fact1487 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1516 : PreconnectedSpace (sp19) :=
  propLogic1 _ _ fact1499 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp19)))
private theorem fact1517 : ¬(IndiscreteTopology (sp19)) :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp19)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic12 _ _ _ fact1516 fact1517 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp19)))
private theorem fact1519 : ¬(Finite (sp19)) :=
  propLogic62 _ _ fact1489 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1520 : ¬(Countable (sp19)) :=
  propLogic62 _ _ fact1490 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1521 : FirstCountableTopology (sp19) :=
  propLogic63 _ _ fact1491 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1522 : SecondCountableTopology (sp19) :=
  propLogic63 _ _ fact1492 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1523 : BaireSpace (sp19) :=
  propLogic35 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1524 : T0Space (sp19) :=
  propLogic63 _ _ fact1494 («conditional_rule.closed-extension-t0» (X := (sp44)))
-- 00001110000000000000000: sum(rationals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact10, fact12, fact14, fact16, fact17, fact18, fact19, fact21, fact22, fact24, fact26, fact28, fact29, fact31, fact33, fact34⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (112 : Nat).testBit i.val) :=
  Core.mk_realises 112 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact21) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact28) (dec_false fact29) (dec_false fact31) (dec_false fact33) (dec_false fact34)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (112 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact35, realises8⟩
-- 00000000000101000000000: sum(real-scott, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (10240 : Nat).testBit i.val) :=
  Core.mk_realises 10240 (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact48) (dec_false fact49) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact61, realises27⟩
-- 00000000000111000000000: sum(telophase, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_true fact73) (dec_true fact74) (dec_true fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact85, realises35⟩
-- 00001000000111000000000: sum(telophase, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_true fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_true fact97) (dec_true fact98) (dec_true fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact109, realises37⟩
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_true fact121) (dec_false fact122) (dec_true fact123) (dec_true fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact133, realises44⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_true fact145) (dec_true fact146) (dec_true fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact157, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_true fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_true fact169) (dec_true fact170) (dec_true fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact181, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_true fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact205, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact210, fact214, fact217, fact219, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact210) (dec_false fact214) (dec_false fact217) (dec_false fact219) (dec_true fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact242, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact707, Shared00.fact710, Shared00.fact699, Shared00.fact712, Shared00.fact694, Shared00.fact713, Shared00.fact706, Shared00.fact683, Shared00.fact702, Shared00.fact684, Shared00.fact687, Shared00.fact692, Shared00.fact690, Shared00.fact700, Shared00.fact691, Shared00.fact689, Shared00.fact688, Shared00.fact716, Shared00.fact696, Shared00.fact693, Shared00.fact697, Shared00.fact703, Shared00.fact686⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared00.fact707) (dec_false Shared00.fact710) (dec_false Shared00.fact699) (dec_false Shared00.fact712) (dec_false Shared00.fact694) (dec_false Shared00.fact713) (dec_false Shared00.fact706) (dec_false Shared00.fact683) (dec_false Shared00.fact702) (dec_false Shared00.fact684) (dec_false Shared00.fact687) (dec_true Shared00.fact692) (dec_true Shared00.fact690) (dec_true Shared00.fact700) (dec_true Shared00.fact691) (dec_true Shared00.fact689) (dec_true Shared00.fact688) (dec_false Shared00.fact716) (dec_false Shared00.fact696) (dec_false Shared00.fact693) (dec_false Shared00.fact697) (dec_false Shared00.fact703) (dec_false Shared00.fact686)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact708, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact640, Shared00.fact643, Shared00.fact634, Shared00.fact645, Shared00.fact627, Shared00.fact646, Shared00.fact639, Shared00.fact615, Shared00.fact636, Shared00.fact616, Shared00.fact618, Shared00.fact623, Shared00.fact621, Shared00.fact635, Shared00.fact622, Shared00.fact620, Shared00.fact619, Shared00.fact649, Shared00.fact631, Shared00.fact625, Shared00.fact632, Shared00.fact638, Shared00.fact617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared00.fact640) (dec_false Shared00.fact643) (dec_false Shared00.fact634) (dec_false Shared00.fact645) (dec_true Shared00.fact627) (dec_false Shared00.fact646) (dec_false Shared00.fact639) (dec_false Shared00.fact615) (dec_false Shared00.fact636) (dec_false Shared00.fact616) (dec_false Shared00.fact618) (dec_true Shared00.fact623) (dec_true Shared00.fact621) (dec_true Shared00.fact635) (dec_true Shared00.fact622) (dec_true Shared00.fact620) (dec_true Shared00.fact619) (dec_false Shared00.fact649) (dec_false Shared00.fact631) (dec_false Shared00.fact625) (dec_false Shared00.fact632) (dec_false Shared00.fact638) (dec_false Shared00.fact617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact641, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact243, fact244, fact245, fact246, fact251, fact259, fact260, fact261, fact265, fact267, fact269, fact276, fact281, fact283, fact289, fact291, fact293, fact294, fact295, fact297, fact300, fact306, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact251) (dec_true fact259) (dec_true fact260) (dec_false fact261) (dec_false fact265) (dec_false fact267) (dec_false fact269) (dec_false fact276) (dec_false fact281) (dec_false fact283) (dec_false fact289) (dec_false fact291) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact297) (dec_true fact300) (dec_false fact306) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact313, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact315, fact317, fact318, fact319, fact320, fact322, fact321, fact326, fact328, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact344, fact345, fact346, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact315) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_true fact320) (dec_true fact322) (dec_true fact321) (dec_false fact326) (dec_false fact328) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact348, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact349, fact350, fact351, fact352, fact250, fact258, fact257, fact353, fact264, fact266, fact268, fact275, fact280, fact282, fact288, fact290, fact292, fact354, fact355, fact296, fact299, fact305, fact309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact349) (dec_true fact350) (dec_false fact351) (dec_false fact352) (dec_true fact250) (dec_true fact258) (dec_true fact257) (dec_false fact353) (dec_false fact264) (dec_false fact266) (dec_false fact268) (dec_false fact275) (dec_false fact280) (dec_false fact282) (dec_false fact288) (dec_false fact290) (dec_false fact292) (dec_false fact354) (dec_false fact355) (dec_false fact296) (dec_true fact299) (dec_false fact305) (dec_false fact309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact312, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact356, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact356) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_true fact362) (dec_true fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_true fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact378) (dec_false fact379) (dec_false fact380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact381, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact382, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact382) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_true fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_true fact403) (dec_false fact404) (dec_false fact405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact406, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact407, fact408, fact409, fact410, fact411, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact424, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact424) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact433, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact453, fact457, fact458, fact461, fact462, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_true fact438) (dec_true fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact453) (dec_false fact457) (dec_false fact458) (dec_true fact461) (dec_false fact462) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact464, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact314, fact248, fact284, fact255, fact249, fact412, fact256, fact325, fact327, fact330, fact329, fact274, fact279, fact273, fact287, fact423, fact425, fact286, fact456, fact343, fact298, fact304, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact314) (dec_true fact248) (dec_true fact284) (dec_true fact255) (dec_true fact249) (dec_true fact412) (dec_true fact256) (dec_false fact325) (dec_false fact327) (dec_false fact330) (dec_false fact329) (dec_false fact274) (dec_false fact279) (dec_false fact273) (dec_false fact287) (dec_true fact423) (dec_false fact425) (dec_false fact286) (dec_false fact456) (dec_false fact343) (dec_true fact298) (dec_false fact304) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact311, realises270⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact465, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact465) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_true fact471) (dec_true fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact489, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_false fact511) (dec_false fact512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact513, realises277⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact514, fact515, fact517, fact516, fact518, fact520, fact519, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact514) (dec_true fact515) (dec_true fact517) (dec_true fact516) (dec_true fact518) (dec_true fact520) (dec_true fact519) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_true fact531) (dec_false fact532) (dec_true fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact539, realises322⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact558, fact560, fact562, fact563, fact564, fact566, fact567⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact563) (dec_true fact564) (dec_true fact566) (dec_false fact567)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact568, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact569, fact570, fact571, fact572, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact582, fact584, fact586, fact588, fact590, fact592, fact593, fact594, fact596, fact598, fact600, fact601⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact596) (dec_true fact598) (dec_true fact600) (dec_false fact601)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact603, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact621, fact623, fact625, fact627, fact628, fact629, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_true fact609) (dec_true fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact621) (dec_false fact623) (dec_false fact625) (dec_false fact627) (dec_true fact628) (dec_true fact629) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact631, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact632, fact633, fact634, fact635, fact573, fact637, fact636, fact638, fact639, fact640, fact641, fact581, fact583, fact585, fact587, fact589, fact591, fact642, fact643, fact595, fact597, fact599, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_true fact573) (dec_true fact637) (dec_true fact636) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact642) (dec_false fact643) (dec_false fact595) (dec_true fact597) (dec_true fact599) (dec_false fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact602, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact645, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact645) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact669, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact670, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact670) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_true fact693) (dec_false fact694)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact695, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact697, fact699, fact700, fact701, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact711, fact713, fact715, fact717, fact719, fact721, fact722, fact723, fact725, fact727, fact729, fact730⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact697) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact711) (dec_true fact713) (dec_false fact715) (dec_false fact717) (dec_false fact719) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact725) (dec_true fact727) (dec_true fact729) (dec_false fact730)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact732, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact733, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact733) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact757, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact696, fact698, fact758, fact759, fact702, fact760, fact761, fact762, fact763, fact764, fact765, fact710, fact712, fact714, fact716, fact718, fact720, fact766, fact767, fact724, fact726, fact728, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact696) (dec_false fact698) (dec_false fact758) (dec_false fact759) (dec_true fact702) (dec_true fact760) (dec_true fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact710) (dec_true fact712) (dec_false fact714) (dec_false fact716) (dec_false fact718) (dec_false fact720) (dec_false fact766) (dec_false fact767) (dec_false fact724) (dec_true fact726) (dec_true fact728) (dec_false fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact731, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact832, Shared00.fact835, Shared00.fact822, Shared00.fact836, Shared00.fact817, Shared00.fact837, Shared00.fact830, Shared00.fact801, Shared00.fact825, Shared00.fact802, Shared00.fact805, Shared00.fact814, Shared00.fact808, Shared00.fact823, Shared00.fact810, Shared00.fact806, Shared00.fact824, Shared00.fact838, Shared00.fact818, Shared00.fact815, Shared00.fact821, Shared00.fact826, Shared00.fact804⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared00.fact832) (dec_false Shared00.fact835) (dec_false Shared00.fact822) (dec_false Shared00.fact836) (dec_false Shared00.fact817) (dec_false Shared00.fact837) (dec_false Shared00.fact830) (dec_false Shared00.fact801) (dec_false Shared00.fact825) (dec_false Shared00.fact802) (dec_false Shared00.fact805) (dec_true Shared00.fact814) (dec_false Shared00.fact808) (dec_true Shared00.fact823) (dec_false Shared00.fact810) (dec_false Shared00.fact806) (dec_false Shared00.fact824) (dec_false Shared00.fact838) (dec_false Shared00.fact818) (dec_false Shared00.fact815) (dec_true Shared00.fact821) (dec_true Shared00.fact826) (dec_false Shared00.fact804)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact833, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781) (dec_true fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact792, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact793, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact793) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_true fact806) (dec_true fact807) (dec_true fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact818, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared00.fact860, Shared00.fact862, Shared00.fact856, Shared00.fact863, Shared00.fact852, Shared00.fact864, Shared00.fact859, Shared00.fact839, Shared00.fact858, Shared00.fact840, Shared00.fact843, Shared00.fact850, Shared00.fact846, Shared00.fact857, Shared00.fact847, Shared00.fact844, fact557, fact559, fact561, Shared00.fact851, Shared00.fact855, fact565, Shared00.fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared00.fact860) (dec_false Shared00.fact862) (dec_false Shared00.fact856) (dec_false Shared00.fact863) (dec_false Shared00.fact852) (dec_false Shared00.fact864) (dec_false Shared00.fact859) (dec_false Shared00.fact839) (dec_false Shared00.fact858) (dec_false Shared00.fact840) (dec_false Shared00.fact843) (dec_true Shared00.fact850) (dec_true Shared00.fact846) (dec_true Shared00.fact857) (dec_false Shared00.fact847) (dec_false Shared00.fact844) (dec_false fact557) (dec_false fact559) (dec_false fact561) (dec_false Shared00.fact851) (dec_true Shared00.fact855) (dec_true fact565) (dec_false Shared00.fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact861, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact842, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact843, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact843) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852) (dec_false fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_true fact865) (dec_false fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact867, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact868, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact868) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_true fact873) (dec_true fact874) (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_false fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact892, realises377⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared01.fact754, Shared01.fact755, Shared01.fact750, Shared01.fact756, Shared01.fact746, Shared01.fact749, Shared01.fact753, Shared01.fact737, Shared01.fact752, Shared01.fact739, Shared01.fact741, Shared01.fact745, Shared01.fact743, Shared01.fact744, Shared01.fact738, Shared01.fact742, Shared01.fact751, Shared01.fact757, Shared01.fact747, Shared01.fact736, Shared01.fact748, Shared01.fact735, Shared01.fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared01.fact754) (dec_false Shared01.fact755) (dec_false Shared01.fact750) (dec_false Shared01.fact756) (dec_false Shared01.fact746) (dec_false Shared01.fact749) (dec_false Shared01.fact753) (dec_false Shared01.fact737) (dec_true Shared01.fact752) (dec_false Shared01.fact739) (dec_true Shared01.fact741) (dec_true Shared01.fact745) (dec_false Shared01.fact743) (dec_true Shared01.fact744) (dec_false Shared01.fact738) (dec_true Shared01.fact742) (dec_false Shared01.fact751) (dec_false Shared01.fact757) (dec_false Shared01.fact747) (dec_false Shared01.fact736) (dec_true Shared01.fact748) (dec_true Shared01.fact735) (dec_false Shared01.fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared01.fact734, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_true fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact916, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact918, fact917, fact920, fact919, fact921, fact922, fact923, fact929, fact930, fact934, fact933, fact935, fact936, fact932, fact937, fact938, fact939, fact940, fact941, fact943, fact944, fact945, fact949⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact918) (dec_true fact917) (dec_true fact920) (dec_true fact919) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact929) (dec_false fact930) (dec_false fact934) (dec_false fact933) (dec_false fact935) (dec_false fact936) (dec_false fact932) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_true fact940) (dec_false fact941) (dec_false fact943) (dec_true fact944) (dec_true fact945) (dec_false fact949)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact950, realises419⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact951, fact952, fact953, fact954, fact956, fact958, fact960, fact961, fact963, fact965, fact967, fact969, fact971, fact973, fact975, fact977, fact979, fact980, fact981, fact983, fact985, fact987, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact956) (dec_false fact958) (dec_false fact960) (dec_false fact961) (dec_false fact963) (dec_false fact965) (dec_false fact967) (dec_false fact969) (dec_true fact971) (dec_false fact973) (dec_false fact975) (dec_true fact977) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_true fact983) (dec_true fact985) (dec_true fact987) (dec_false fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact991, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact992, fact993, fact994, fact995, fact955, fact957, fact959, fact996, fact962, fact964, fact966, fact968, fact970, fact972, fact974, fact976, fact978, fact997, fact998, fact982, fact984, fact986, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact955) (dec_false fact957) (dec_false fact959) (dec_false fact996) (dec_false fact962) (dec_false fact964) (dec_false fact966) (dec_false fact968) (dec_true fact970) (dec_false fact972) (dec_false fact974) (dec_true fact976) (dec_false fact978) (dec_false fact997) (dec_false fact998) (dec_true fact982) (dec_true fact984) (dec_true fact986) (dec_false fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact990, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared01.fact1054, fact999, fact1000, fact1001, Shared01.fact1036, Shared01.fact1059, Shared01.fact1052, Shared01.fact1015, Shared01.fact1047, Shared01.fact1017, Shared01.fact1019, Shared01.fact1030, Shared01.fact1026, Shared01.fact1043, Shared01.fact1028, Shared01.fact1023, Shared01.fact1045, fact1002, Shared01.fact1038, Shared01.fact1033, Shared01.fact1041, Shared01.fact1050, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false Shared01.fact1054) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true Shared01.fact1036) (dec_false Shared01.fact1059) (dec_false Shared01.fact1052) (dec_false Shared01.fact1015) (dec_false Shared01.fact1047) (dec_false Shared01.fact1017) (dec_false Shared01.fact1019) (dec_false Shared01.fact1030) (dec_true Shared01.fact1026) (dec_false Shared01.fact1043) (dec_false Shared01.fact1028) (dec_true Shared01.fact1023) (dec_false Shared01.fact1045) (dec_false fact1002) (dec_false Shared01.fact1038) (dec_true Shared01.fact1033) (dec_true Shared01.fact1041) (dec_true Shared01.fact1050) (dec_false fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared01.fact1057, realises464⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_true fact1008) (dec_true fact1009) (dec_true fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_true fact1023) (dec_true fact1024) (dec_true fact1025) (dec_false fact1026)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1027, realises466⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact1028, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact1028) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_true fact1040) (dec_false fact1041) (dec_true fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact1052, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_true fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1076, realises539⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact648, Shared01.fact651, Shared01.fact645, Shared01.fact653, Shared01.fact642, Shared01.fact654, Shared01.fact647, fact9, fact11, fact13, fact15, fact47, fact1077, fact50, fact20, Shared01.fact639, fact23, fact25, fact27, Shared01.fact641, fact30, fact32, Shared01.fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared01.fact648) (dec_false Shared01.fact651) (dec_false Shared01.fact645) (dec_false Shared01.fact653) (dec_true Shared01.fact642) (dec_true Shared01.fact654) (dec_true Shared01.fact647) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact1077) (dec_true fact50) (dec_false fact20) (dec_false Shared01.fact639) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared01.fact641) (dec_false fact30) (dec_false fact32) (dec_true Shared01.fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact649, realises544⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_true fact1091) (dec_true fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1101, realises553⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1102, fact1103, fact1105, fact1106, fact1107, fact1109, fact1108, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact1102) (dec_true fact1103) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_true fact1109) (dec_true fact1108) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_false fact1115) (dec_true fact1116) (dec_true fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1126, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1150, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared01.fact597, Shared01.fact599, Shared01.fact593, Shared01.fact600, Shared01.fact590, Shared01.fact601, Shared01.fact595, fact1152, fact1153, fact1154, fact1155, Shared01.fact587, fact1156, Shared01.fact594, Shared01.fact585, Shared01.fact584, fact1157, Shared01.fact602, fact1158, fact1159, Shared01.fact592, fact1160, Shared01.fact583⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared01.fact597) (dec_false Shared01.fact599) (dec_false Shared01.fact593) (dec_false Shared01.fact600) (dec_true Shared01.fact590) (dec_true Shared01.fact601) (dec_true Shared01.fact595) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true Shared01.fact587) (dec_true fact1156) (dec_true Shared01.fact594) (dec_true Shared01.fact585) (dec_false Shared01.fact584) (dec_false fact1157) (dec_false Shared01.fact602) (dec_false fact1158) (dec_false fact1159) (dec_false Shared01.fact592) (dec_false fact1160) (dec_true Shared01.fact583)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared01.fact598, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1161, fact1162, fact1163, fact1164, fact1165, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1179, fact1181, fact1182, fact1184, fact1185, fact1186, fact1187, fact1188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_true fact1168) (dec_true fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1179) (dec_false fact1181) (dec_false fact1182) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_true fact1188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1189, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1213, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact544, Shared00.fact547, Shared00.fact538, Shared00.fact549, Shared00.fact532, Shared00.fact550, Shared00.fact542, Shared00.fact512, Shared00.fact540, Shared00.fact515, Shared00.fact522, Shared00.fact529, Shared00.fact526, Shared00.fact539, Shared00.fact527, Shared00.fact524, Shared00.fact523, Shared00.fact557, Shared00.fact535, Shared00.fact531, Shared00.fact536, Shared00.fact541, Shared00.fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared00.fact544) (dec_false Shared00.fact547) (dec_false Shared00.fact538) (dec_false Shared00.fact549) (dec_false Shared00.fact532) (dec_false Shared00.fact550) (dec_false Shared00.fact542) (dec_false Shared00.fact512) (dec_false Shared00.fact540) (dec_false Shared00.fact515) (dec_false Shared00.fact522) (dec_true Shared00.fact529) (dec_true Shared00.fact526) (dec_true Shared00.fact539) (dec_true Shared00.fact527) (dec_true Shared00.fact524) (dec_true Shared00.fact523) (dec_false Shared00.fact557) (dec_false Shared00.fact535) (dec_false Shared00.fact531) (dec_false Shared00.fact536) (dec_false Shared00.fact541) (dec_true Shared00.fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact546, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared03.fact712, Shared03.fact715, Shared03.fact814, Shared03.fact817, Shared03.fact700, Shared03.fact688, Shared03.fact687, Shared03.fact807, Shared03.fact815, Shared03.fact809, Shared03.fact808, Shared03.fact696, Shared03.fact693, Shared03.fact686, Shared03.fact685, Shared03.fact811, Shared03.fact684, Shared03.fact819, Shared03.fact813, Shared03.fact812, Shared03.fact806, Shared03.fact816, Shared03.fact810⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared03.fact712) (dec_false Shared03.fact715) (dec_false Shared03.fact814) (dec_false Shared03.fact817) (dec_true Shared03.fact700) (dec_true Shared03.fact688) (dec_true Shared03.fact687) (dec_false Shared03.fact807) (dec_false Shared03.fact815) (dec_false Shared03.fact809) (dec_false Shared03.fact808) (dec_true Shared03.fact696) (dec_true Shared03.fact693) (dec_true Shared03.fact686) (dec_true Shared03.fact685) (dec_true Shared03.fact811) (dec_true Shared03.fact684) (dec_false Shared03.fact819) (dec_false Shared03.fact813) (dec_false Shared03.fact812) (dec_false Shared03.fact806) (dec_false Shared03.fact816) (dec_true Shared03.fact810)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared03.fact699, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared01.fact1082, Shared01.fact1081, fact1166, Shared01.fact1080, Shared01.fact1100, fact1167, Shared01.fact1103, Shared01.fact1078, Shared01.fact1101, Shared01.fact1084, Shared01.fact1083, Shared01.fact1096, Shared01.fact1089, Shared01.fact1094, Shared01.fact1095, fact1178, fact1180, Shared01.fact1092, fact1183, Shared01.fact1099, Shared01.fact1077, Shared01.fact1102, Shared01.fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared01.fact1082) (dec_true Shared01.fact1081) (dec_true fact1166) (dec_true Shared01.fact1080) (dec_true Shared01.fact1100) (dec_true fact1167) (dec_true Shared01.fact1103) (dec_false Shared01.fact1078) (dec_false Shared01.fact1101) (dec_false Shared01.fact1084) (dec_false Shared01.fact1083) (dec_true Shared01.fact1096) (dec_false Shared01.fact1089) (dec_true Shared01.fact1094) (dec_true Shared01.fact1095) (dec_true fact1178) (dec_false fact1180) (dec_true Shared01.fact1092) (dec_false fact1183) (dec_false Shared01.fact1099) (dec_false Shared01.fact1077) (dec_false Shared01.fact1102) (dec_true Shared01.fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared01.fact1104, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1237, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1238, fact1239, fact1241, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1240, fact1257, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1238) (dec_false fact1239) (dec_false fact1241) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1240) (dec_false fact1257) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_true fact1263) (dec_true fact1264) (dec_true fact1265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1266, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1267, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1267) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1292, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1316, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1317, fact1319, fact1321, fact1325, fact1318, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1320, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1325) (dec_false fact1318) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334) (dec_false fact1335) (dec_false fact1320) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1343, realises915⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1344, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_true fact1366) (dec_true fact1367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1368, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1369, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1369) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_true fact1382) (dec_true fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1393, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact742, Shared02.fact745, Shared02.fact735, Shared02.fact746, Shared02.fact731, Shared02.fact747, Shared02.fact741, Shared02.fact711, Shared02.fact738, Shared02.fact714, Shared02.fact721, Shared02.fact729, Shared02.fact725, Shared02.fact736, Shared02.fact726, Shared02.fact723, fact620, fact622, fact624, fact626, Shared02.fact734, Shared02.fact739, Shared02.fact716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared02.fact742) (dec_false Shared02.fact745) (dec_false Shared02.fact735) (dec_false Shared02.fact746) (dec_true Shared02.fact731) (dec_true Shared02.fact747) (dec_true Shared02.fact741) (dec_false Shared02.fact711) (dec_false Shared02.fact738) (dec_false Shared02.fact714) (dec_false Shared02.fact721) (dec_true Shared02.fact729) (dec_true Shared02.fact725) (dec_true Shared02.fact736) (dec_false Shared02.fact726) (dec_false Shared02.fact723) (dec_false fact620) (dec_false fact622) (dec_false fact624) (dec_false fact626) (dec_true Shared02.fact734) (dec_true Shared02.fact739) (dec_true Shared02.fact716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact744, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1414, fact1415, fact1416, fact1417, fact1418⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_true fact1417) (dec_true fact1418)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1419, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared02.fact718, Shared02.fact717, Shared02.fact1047, Shared02.fact1049, Shared02.fact730, Shared02.fact1050, Shared02.fact740, Shared02.fact719, Shared02.fact737, Shared02.fact713, Shared02.fact720, Shared02.fact728, Shared02.fact724, Shared02.fact727, Shared02.fact712, Shared02.fact722, Shared02.fact1048, Shared02.fact1051, fact1413, Shared02.fact1046, Shared02.fact733, Shared02.fact732, Shared02.fact715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared02.fact718) (dec_true Shared02.fact717) (dec_false Shared02.fact1047) (dec_false Shared02.fact1049) (dec_true Shared02.fact730) (dec_true Shared02.fact1050) (dec_true Shared02.fact740) (dec_false Shared02.fact719) (dec_false Shared02.fact737) (dec_false Shared02.fact713) (dec_false Shared02.fact720) (dec_true Shared02.fact728) (dec_true Shared02.fact724) (dec_true Shared02.fact727) (dec_false Shared02.fact712) (dec_false Shared02.fact722) (dec_false Shared02.fact1048) (dec_false Shared02.fact1051) (dec_false fact1413) (dec_false Shared02.fact1046) (dec_true Shared02.fact733) (dec_true Shared02.fact732) (dec_true Shared02.fact715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared02.fact743, realises921⟩
-- 00001110100000010000110: smyth-powerdomain-rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1117 : (¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T1Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(T2Space (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Finite (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(Countable (TopologyByExample.SmythPowerdomain ℚ))) ∧ (FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ)) ∧ (¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1425, fact1426, fact1428, fact1429, fact1432, fact1431, fact1430, fact1424, fact1420, fact1436, fact1435, fact1433, fact1437, fact1434, fact1438, fact1439, fact1440, fact1442, fact1443, fact1423, fact1444, fact1422, fact1445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1117 : Core.studyRow (TopologyByExample.SmythPowerdomain ℚ) = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  Core.mk_realises 3178864 (dec_false fact1425) (dec_false fact1426) (dec_false fact1428) (dec_false fact1429) (dec_true fact1432) (dec_true fact1431) (dec_true fact1430) (dec_false fact1424) (dec_true fact1420) (dec_false fact1436) (dec_false fact1435) (dec_false fact1433) (dec_false fact1437) (dec_false fact1434) (dec_false fact1438) (dec_true fact1439) (dec_false fact1440) (dec_false fact1442) (dec_false fact1443) (dec_false fact1423) (dec_true fact1444) (dec_true fact1422) (dec_false fact1445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1117 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178864 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SmythPowerdomain ℚ), inferInstance, fact1421, realises1117⟩
-- 00001110100000010000111: closed-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1120 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) := ⟨fact1446, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1120 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  Core.mk_realises 7373168 (dec_false fact1446) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_true fact1451) (dec_true fact1452) (dec_true fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1120 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7373168 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1470, realises1120⟩
-- 00001110100010010000110: open-extension(smyth-powerdomain-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1121 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1121 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  Core.mk_realises 3182960 (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false fact1493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182960 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)), inferInstance, fact1494, realises1121⟩
-- 00001110100010010000111: closed-extension(open-extension(smyth-powerdomain-rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1122 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) := ⟨fact1495, fact1496, fact1498, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1122 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  Core.mk_realises 7377264 (dec_false fact1495) (dec_false fact1496) (dec_false fact1498) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_false fact1506) (dec_true fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1518) (dec_false fact1519) (dec_false fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377264 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))), inferInstance, fact1524, realises1122⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
