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
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp20 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp22 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp23 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp27 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp28 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp30 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp32 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp33 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp34 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp35 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp36 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp37 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp38 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp39 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp41 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp42 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp43 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp44 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp45 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp47 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp56 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp58 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp59 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp62 := (TopologyByExample.Telophase) × (ℚ)
private noncomputable abbrev sp63 := ℚ × WithDiscreteTopology ℝ
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic80 _ _ _ Shared00.fact871 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact1 : ¬(T1Space (sp40)) :=
  propLogic80 _ _ _ Shared00.fact874 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic80 _ _ _ Shared00.fact868 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact3 : ¬(T2Space (sp40)) :=
  propLogic80 _ _ _ Shared00.fact876 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact4 : TopologyByExample.DSpace (sp40) :=
  propLogic81 _ _ _ Shared02.fact798 Shared00.fact865 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic81 _ _ _ Shared01.fact665 Shared00.fact877 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact6 : TopologyByExample.SoberSpace (sp40) :=
  propLogic81 _ _ _ Shared02.fact803 Shared00.fact870 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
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
private theorem fact9 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := condition7
  have _h20 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ Shared02.fact482 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic80 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact11 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h25 : Nonempty TopologyByExample.Telophase := condition7
  have _h26 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic72 _ _ _ _ _ Shared02.fact687 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic80 _ _ _ fact11 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact13 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h31 : Nonempty TopologyByExample.Telophase := condition7
  have _h32 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ Shared02.fact486 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic80 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact15 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h37 : Nonempty TopologyByExample.Telophase := condition7
  have _h38 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ Shared02.fact485 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact16 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic80 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact17 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact18 : ¬(CompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact19 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact20 : ¬(PrespectralSpace (sp51)) :=
  have _h49 : Nonempty TopologyByExample.Telophase := condition7
  have _h50 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic70 _ _ _ Shared03.fact657 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact21 : ¬(PrespectralSpace (sp40)) :=
  propLogic80 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic80 _ _ _ Shared00.fact860 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h57 : Nonempty TopologyByExample.Telophase := condition7
  have _h58 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic70 _ _ _ Shared02.fact1073 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic80 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact25 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h63 : Nonempty TopologyByExample.Telophase := condition7
  have _h64 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ Shared01.fact743 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic80 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact27 : ¬(Finite (sp51)) :=
  have _h69 : Nonempty TopologyByExample.Telophase := condition7
  have _h70 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic67 _ _ _ Shared01.fact735 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact28 : ¬(Finite (sp40)) :=
  propLogic80 _ _ _ fact27 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact29 : ¬(Countable (sp40)) :=
  propLogic80 _ _ _ Shared00.fact862 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact30 : ¬(FirstCountableTopology (sp51)) :=
  have _h77 : Nonempty TopologyByExample.Telophase := condition7
  propLogic40 _ _ Shared02.fact481 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(FirstCountableTopology (sp40)) :=
  propLogic80 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact32 : ¬(SecondCountableTopology (sp51)) :=
  have _h82 : Nonempty TopologyByExample.Telophase := condition7
  propLogic40 _ _ Shared02.fact564 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact33 : ¬(SecondCountableTopology (sp40)) :=
  propLogic80 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact34 : ¬(BaireSpace (sp40)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact35 : T0Space (sp40) :=
  propLogic81 _ _ _ Shared02.fact807 Shared00.fact873 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact36 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic67 _ _ _ Shared00.fact871 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact37 : ¬(T1Space (sp20)) :=
  propLogic67 _ _ _ Shared00.fact874 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic67 _ _ _ Shared00.fact868 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact39 : ¬(T2Space (sp20)) :=
  propLogic67 _ _ _ Shared00.fact876 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic70 _ _ _ Shared03.fact917 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact41 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic70 _ _ _ Shared03.fact924 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact42 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic70 _ _ _ Shared03.fact925 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact43 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic67 _ _ _ fact9 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact44 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic67 _ _ _ fact11 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact45 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic67 _ _ _ fact13 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact46 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic67 _ _ _ fact15 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact47 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact675 Shared02.fact500 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact48 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic76 _ _ _ Shared03.fact915 fact47 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact49 : ¬(CompactSpace (sp20)) :=
  propLogic70 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact50 : LocallyCompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact674 Shared02.fact490 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact51 : LocallyCompactSpace (sp20) :=
  propLogic76 _ _ _ Shared03.fact914 fact50 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact52 : ¬(PrespectralSpace (sp20)) :=
  propLogic67 _ _ _ fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact53 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic67 _ _ _ Shared00.fact860 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact54 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic67 _ _ _ fact23 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact55 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic67 _ _ _ fact25 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact56 : ¬(Finite (sp20)) :=
  propLogic67 _ _ _ fact27 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact57 : ¬(Countable (sp20)) :=
  propLogic67 _ _ _ Shared00.fact862 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact58 : ¬(FirstCountableTopology (sp20)) :=
  propLogic67 _ _ _ fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact59 : ¬(SecondCountableTopology (sp20)) :=
  propLogic67 _ _ _ fact32 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact60 : ¬(BaireSpace (sp20)) :=
  propLogic70 _ _ _ Shared03.fact904 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact61 : T0Space (sp20) :=
  propLogic76 _ _ _ Shared03.fact896 Shared00.fact873 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp51)))
private theorem fact62 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact691 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact63 : ¬(T1Space (sp22)) :=
  propLogic80 _ _ _ Shared02.fact693 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact64 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact685 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact65 : ¬(T2Space (sp22)) :=
  propLogic80 _ _ _ Shared02.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact66 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact682 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact67 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact695 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact68 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact690 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact69 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic80 _ _ _ Shared02.fact672 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact688 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact71 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact673 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact72 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact675 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact73 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic81 _ _ _ Shared03.fact675 Shared02.fact680 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact74 : CompactSpace (sp22) :=
  propLogic81 _ _ _ Shared03.fact671 Shared02.fact678 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact75 : LocallyCompactSpace (sp22) :=
  propLogic81 _ _ _ Shared03.fact674 Shared02.fact686 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact76 : ¬(PrespectralSpace (sp22)) :=
  propLogic79 _ _ _ Shared03.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic79 _ _ _ Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact78 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic79 _ _ _ Shared02.fact1073 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact696 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact80 : ¬(Finite (sp22)) :=
  propLogic80 _ _ _ Shared02.fact683 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact81 : ¬(Countable (sp22)) :=
  propLogic80 _ _ _ Shared02.fact681 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact82 : ¬(FirstCountableTopology (sp22)) :=
  propLogic80 _ _ _ Shared02.fact684 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact83 : ¬(SecondCountableTopology (sp22)) :=
  propLogic80 _ _ _ Shared02.fact689 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact84 : ¬(BaireSpace (sp22)) :=
  propLogic80 _ _ _ Shared02.fact674 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact85 : T0Space (sp22) :=
  propLogic81 _ _ _ Shared03.fact696 Shared02.fact692 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp44)))
private theorem fact86 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact567 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact87 : ¬(T1Space (sp31)) :=
  propLogic80 _ _ _ Shared02.fact570 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact88 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact560 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact89 : ¬(T2Space (sp31)) :=
  propLogic80 _ _ _ Shared02.fact572 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact90 : TopologyByExample.DSpace (sp31) :=
  propLogic81 _ _ _ Shared02.fact730 Shared02.fact553 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact573 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact566 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact93 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic80 _ _ _ Shared02.fact534 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact94 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact563 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact95 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact537 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact96 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact539 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact97 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic81 _ _ _ Shared03.fact675 Shared02.fact549 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact98 : CompactSpace (sp31) :=
  propLogic81 _ _ _ Shared03.fact671 Shared02.fact544 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact99 : LocallyCompactSpace (sp31) :=
  propLogic81 _ _ _ Shared03.fact674 Shared02.fact561 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact100 : ¬(PrespectralSpace (sp31)) :=
  propLogic79 _ _ _ Shared03.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic79 _ _ _ Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact102 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic79 _ _ _ Shared02.fact1073 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact103 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact576 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact104 : ¬(Finite (sp31)) :=
  propLogic80 _ _ _ Shared02.fact557 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact105 : ¬(Countable (sp31)) :=
  propLogic80 _ _ _ Shared02.fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact106 : ¬(FirstCountableTopology (sp31)) :=
  propLogic80 _ _ _ Shared02.fact558 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact107 : ¬(SecondCountableTopology (sp31)) :=
  propLogic80 _ _ _ Shared02.fact565 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact108 : ¬(BaireSpace (sp31)) :=
  propLogic80 _ _ _ Shared02.fact538 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact109 : T0Space (sp31) :=
  propLogic81 _ _ _ Shared03.fact696 Shared02.fact568 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp57)))
private theorem fact110 : TopologyByExample.TDSpace (sp13) :=
  propLogic81 _ _ _ Shared03.fact936 Shared00.fact550 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(T1Space (sp13)) :=
  propLogic80 _ _ _ Shared00.fact553 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(T2Space (sp13)) :=
  propLogic80 _ _ _ Shared00.fact555 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact556 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact548 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic80 _ _ _ Shared00.fact513 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact541 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact517 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic81 _ _ _ Shared03.fact950 Shared00.fact527 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : ¬(CompactSpace (sp13)) :=
  propLogic79 _ _ _ Shared03.fact943 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : LocallyCompactSpace (sp13) :=
  propLogic81 _ _ _ Shared03.fact948 Shared00.fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : PrespectralSpace (sp13) :=
  propLogic81 _ _ _ Shared03.fact949 Shared00.fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact557 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(Finite (sp13)) :=
  propLogic80 _ _ _ Shared00.fact533 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(Countable (sp13)) :=
  propLogic80 _ _ _ Shared00.fact529 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(FirstCountableTopology (sp13)) :=
  propLogic79 _ _ _ Shared03.fact931 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : ¬(SecondCountableTopology (sp13)) :=
  propLogic79 _ _ _ Shared03.fact956 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(BaireSpace (sp13)) :=
  propLogic80 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : T0Space (sp13) :=
  propLogic81 _ _ _ Shared03.fact958 Shared00.fact551 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic79 _ _ _ Shared02.fact515 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact135 : ¬(T1Space (sp11)) :=
  propLogic80 _ _ _ Shared00.fact553 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact537 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact137 : ¬(T2Space (sp11)) :=
  propLogic80 _ _ _ Shared00.fact555 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact138 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact556 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact548 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact141 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic80 _ _ _ Shared00.fact513 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact541 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact514 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact517 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic81 _ _ _ Shared02.fact500 Shared00.fact527 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : CompactSpace (sp11) :=
  propLogic81 _ _ _ Shared02.fact497 Shared00.fact521 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : LocallyCompactSpace (sp11) :=
  propLogic81 _ _ _ Shared02.fact490 Shared00.fact538 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : PrespectralSpace (sp11) :=
  propLogic81 _ _ _ Shared02.fact489 Shared00.fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact518 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact540 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact557 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(Finite (sp11)) :=
  propLogic80 _ _ _ Shared00.fact533 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(Countable (sp11)) :=
  propLogic80 _ _ _ Shared00.fact529 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(FirstCountableTopology (sp11)) :=
  propLogic79 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : ¬(SecondCountableTopology (sp11)) :=
  propLogic79 _ _ _ Shared02.fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(BaireSpace (sp11)) :=
  propLogic80 _ _ _ Shared00.fact516 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact157 : T0Space (sp11) :=
  propLogic81 _ _ _ Shared02.fact517 Shared00.fact551 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact158 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic79 _ _ _ Shared02.fact515 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(T1Space (sp23)) :=
  propLogic79 _ _ _ Shared02.fact569 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact483 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(T2Space (sp23)) :=
  propLogic80 _ _ _ Shared03.fact501 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : TopologyByExample.DSpace (sp23) :=
  propLogic81 _ _ _ Shared02.fact552 Shared03.fact474 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact492 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic80 _ _ _ Shared03.fact445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact488 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact448 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact455 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared02.fact500 Shared03.fact469 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : CompactSpace (sp23) :=
  propLogic81 _ _ _ Shared02.fact497 Shared03.fact460 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : LocallyCompactSpace (sp23) :=
  propLogic81 _ _ _ Shared02.fact490 Shared03.fact484 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : PrespectralSpace (sp23) :=
  propLogic81 _ _ _ Shared02.fact489 Shared03.fact464 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact457 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact486 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact503 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(Finite (sp23)) :=
  propLogic80 _ _ _ Shared03.fact476 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(Countable (sp23)) :=
  propLogic80 _ _ _ Shared03.fact471 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(FirstCountableTopology (sp23)) :=
  propLogic79 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(SecondCountableTopology (sp23)) :=
  propLogic79 _ _ _ Shared02.fact564 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(BaireSpace (sp23)) :=
  propLogic80 _ _ _ Shared03.fact454 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : T0Space (sp23) :=
  propLogic81 _ _ _ Shared02.fact517 Shared03.fact498 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic67 _ _ _ Shared02.fact515 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact183 : ¬(T1Space (sp60)) :=
  propLogic67 _ _ _ Shared02.fact569 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic67 _ _ _ Shared01.fact736 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact185 : ¬(T2Space (sp60)) :=
  propLogic67 _ _ _ Shared01.fact741 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact186 : TopologyByExample.DSpace (sp60) :=
  propLogic76 _ _ _ Shared02.fact798 Shared02.fact552 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact187 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic76 _ _ _ Shared01.fact665 Shared02.fact492 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact188 : TopologyByExample.SoberSpace (sp60) :=
  propLogic76 _ _ _ Shared02.fact803 Shared02.fact491 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact189 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic70 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact190 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact191 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact192 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact193 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact194 : ¬(CompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact195 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact196 : ¬(PrespectralSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact197 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic76 _ _ _ Shared01.fact645 Shared01.fact725 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact198 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic67 _ _ _ Shared01.fact743 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact200 : ¬(Finite (sp60)) :=
  propLogic70 _ _ _ Shared01.fact658 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact201 : ¬(Countable (sp60)) :=
  propLogic67 _ _ _ Shared02.fact550 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact202 : ¬(FirstCountableTopology (sp60)) :=
  propLogic67 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact203 : ¬(SecondCountableTopology (sp60)) :=
  propLogic67 _ _ _ Shared02.fact564 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact204 : ¬(BaireSpace (sp60)) :=
  propLogic70 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact205 : T0Space (sp60) :=
  propLogic76 _ _ _ Shared02.fact807 Shared02.fact517 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact206 : T0Space Prop := inferInstance
private theorem fact207 : Finite Prop := inferInstance
private theorem fact208 : AlexandrovDiscrete Prop :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact209 : TopologyByExample.TDSpace Prop :=
  propLogic5 _ _ _ fact206 fact208 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact210 : TopologyByExample.TDSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact169 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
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
  propLogic67 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact215 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact216 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact217 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h446 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h447 : Nonempty Prop := condition213
  propLogic71 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact218 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact211 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact219 : ¬(T2Space (sp58)) :=
  have _h452 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h453 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact220 : TopologyByExample.SoberSpace Prop :=
  propLogic21 _ _ _ fact207 fact206 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact221 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact222 : TopologyByExample.DSpace Prop :=
  propLogic26 _ _ _ fact206 fact221 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact223 : TopologyByExample.DSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact190 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact224 : TopologyByExample.WellFilteredSpace (sp58) :=
  have _h464 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h465 : Nonempty Prop := condition213
  propLogic123 _ _ _ _ _ Shared03.fact200 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact225 : TopologyByExample.SoberSpace (sp58) :=
  propLogic29 _ _ _ Shared03.fact185 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact226 : ¬(AlexandrovDiscrete (sp58)) :=
  have _h470 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h471 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact166 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact227 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  have _h474 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h475 : Nonempty Prop := condition213
  propLogic73 _ _ _ _ _ Shared03.fact195 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact228 : ¬(TopologyByExample.BSpace (sp58)) :=
  have _h478 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h479 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact171 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact229 : ¬(TopologyByExample.CSpace (sp58)) :=
  have _h482 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h483 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact170 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact230 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  have _h486 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h487 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact186 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact231 : ¬(CompactSpace (sp58)) :=
  have _h490 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h491 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact179 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact232 : ¬(LocallyCompactSpace (sp58)) :=
  have _h494 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h495 : Nonempty Prop := condition213
  propLogic99 _ _ _ Shared03.fact183 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact233 : ¬(PrespectralSpace (sp58)) :=
  have _h498 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h499 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact184 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact234 : TopologyByExample.CoherentSpace (sp58) :=
  have _h502 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h503 : Nonempty Prop := condition213
  propLogic124 _ _ _ _ _ Shared03.fact176 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact235 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  have _h506 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h507 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact194 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact236 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h510 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h511 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact201 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(Finite (sp58)) :=
  have _h514 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h515 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact192 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact238 : ¬(Countable (sp58)) :=
  have _h518 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h519 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared03.fact189 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact239 : ¬(FirstCountableTopology (sp58)) :=
  have _h522 : Nonempty Prop := condition213
  propLogic40 _ _ Shared03.fact193 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact240 : ¬(SecondCountableTopology (sp58)) :=
  have _h525 : Nonempty Prop := condition213
  propLogic40 _ _ Shared03.fact196 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact241 : ¬(BaireSpace (sp58)) :=
  have _h528 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := condition212
  have _h529 : Nonempty Prop := condition213
  propLogic68 _ _ _ _ _ _ _ Shared03.fact174 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact242 : T0Space (sp58) :=
  propLogic29 _ _ _ Shared03.fact197 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact243 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic70 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact244 : ¬(T1Space (sp15)) :=
  propLogic70 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact245 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic70 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact246 : ¬(T2Space (sp15)) :=
  propLogic70 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact247 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact248 : T1Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact249 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact250 : TopologyByExample.DSpace (sp42) :=
  propLogic29 _ _ _ fact249 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact251 : TopologyByExample.DSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact407 fact250 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact252 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact253 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact252 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact254 : T25Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact255 : T2Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact254 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact256 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact257 : TopologyByExample.SoberSpace (sp42) :=
  propLogic29 _ _ _ fact256 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact258 : TopologyByExample.WellFilteredSpace (sp42) :=
  propLogic4 _ _ fact257 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp42)))
private theorem fact259 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact409 fact258 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact260 : TopologyByExample.SoberSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact408 fact257 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic70 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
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
  propLogic72 _ _ _ _ _ Shared03.fact487 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact265 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic67 _ _ _ fact264 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact266 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h577 : Nonempty TopologyByExample.Tangora := condition262
  have _h578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact267 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic67 _ _ _ fact266 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact268 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h583 : Nonempty TopologyByExample.Tangora := condition262
  have _h584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact446 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact269 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic67 _ _ _ fact268 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact270 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact271 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact272 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic14 _ _ _ fact255 fact271 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact273 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact274 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic9 _ _ _ fact256 fact273 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  have _h597 : Nonempty TopologyByExample.Tangora := condition262
  have _h598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic70 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact276 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic67 _ _ _ fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact277 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact278 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact279 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact280 : ¬(CompactSpace (sp42)) :=
  have _h607 : Nonempty TopologyByExample.Tangora := condition262
  have _h608 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic70 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact281 : ¬(CompactSpace (sp15)) :=
  propLogic67 _ _ _ fact280 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact282 : ¬(LocallyCompactSpace (sp42)) :=
  have _h613 : Nonempty TopologyByExample.Tangora := condition262
  have _h614 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact283 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic67 _ _ _ fact282 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact284 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact255 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact285 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact286 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact287 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic2 _ _ _ fact284 fact286 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact288 : ¬(PrespectralSpace (sp42)) :=
  have _h627 : Nonempty TopologyByExample.Tangora := condition262
  have _h628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic70 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact289 : ¬(PrespectralSpace (sp15)) :=
  propLogic67 _ _ _ fact288 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h633 : Nonempty TopologyByExample.Tangora := condition262
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic69 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic67 _ _ _ fact290 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h639 : Nonempty TopologyByExample.Tangora := condition262
  have _h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact293 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic67 _ _ _ fact292 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact294 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic70 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact295 : ¬(Finite (sp15)) :=
  propLogic70 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact296 : ¬(Countable (sp42)) :=
  have _h649 : Nonempty TopologyByExample.Tangora := condition262
  have _h650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact470 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact297 : ¬(Countable (sp15)) :=
  propLogic67 _ _ _ fact296 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact298 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact299 : FirstCountableTopology (sp42) :=
  propLogic29 _ _ _ fact298 Shared03.fact480 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact300 : FirstCountableTopology (sp15) :=
  propLogic76 _ _ _ Shared03.fact426 fact299 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact301 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact302 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic17 _ _ fact301 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact303 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact304 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact305 : ¬(SecondCountableTopology (sp42)) :=
  have _h665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic40 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact306 : ¬(SecondCountableTopology (sp15)) :=
  propLogic67 _ _ _ fact305 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact307 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact308 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h671 : Nonempty TopologyByExample.Tangora := condition262
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact309 : ¬(BaireSpace (sp42)) :=
  have _h673 : Nonempty TopologyByExample.Tangora := condition262
  have _h674 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic68 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact310 : ¬(BaireSpace (sp15)) :=
  propLogic67 _ _ _ fact309 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact311 : T0Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact312 : T0Space (sp42) :=
  propLogic29 _ _ _ fact311 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact313 : T0Space (sp15) :=
  propLogic76 _ _ _ Shared03.fact397 fact312 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact314 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact315 : TopologyByExample.TDSpace (sp35) :=
  propLogic29 _ _ _ fact314 Shared02.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition316 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h689 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h689
private theorem fact317 : ¬(T1Space (sp35)) :=
  have _h688 : Nonempty TopologyByExample.Tangora := condition262
  have _h690 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic67 _ _ _ Shared02.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h693 : Nonempty TopologyByExample.Tangora := condition262
  have _h694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic71 _ _ _ Shared02.fact316 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact319 : ¬(T2Space (sp35)) :=
  have _h697 : Nonempty TopologyByExample.Tangora := condition262
  have _h698 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic67 _ _ _ Shared02.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact320 : TopologyByExample.DSpace (sp35) :=
  propLogic29 _ _ _ fact249 Shared02.fact313 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact321 : TopologyByExample.SoberSpace (sp35) :=
  propLogic29 _ _ _ fact256 Shared02.fact319 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact322 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp35)))
private theorem fact323 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact324 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact323 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact325 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact326 : ¬(AlexandrovDiscrete (sp35)) :=
  have _h711 : Nonempty TopologyByExample.Tangora := condition262
  have _h712 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact325 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact314 fact325 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  have _h717 : Nonempty TopologyByExample.Tangora := condition262
  have _h718 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic73 _ _ _ _ _ fact327 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact314 fact325 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact330 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact331 : ¬(TopologyByExample.BSpace (sp35)) :=
  have _h725 : Nonempty TopologyByExample.Tangora := condition262
  have _h726 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact330 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact332 : ¬(TopologyByExample.CSpace (sp35)) :=
  have _h729 : Nonempty TopologyByExample.Tangora := condition262
  have _h730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact329 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  have _h733 : Nonempty TopologyByExample.Tangora := condition262
  have _h734 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact334 : ¬(CompactSpace (sp35)) :=
  have _h737 : Nonempty TopologyByExample.Tangora := condition262
  have _h738 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact335 : ¬(LocallyCompactSpace (sp35)) :=
  have _h741 : Nonempty TopologyByExample.Tangora := condition262
  have _h742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact336 : ¬(PrespectralSpace (sp35)) :=
  have _h745 : Nonempty TopologyByExample.Tangora := condition262
  have _h746 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact337 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  have _h749 : Nonempty TopologyByExample.Tangora := condition262
  have _h750 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic69 _ _ _ _ _ Shared02.fact307 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact338 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  have _h753 : Nonempty TopologyByExample.Tangora := condition262
  have _h754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic67 _ _ _ Shared02.fact317 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h757 : Nonempty TopologyByExample.Tangora := condition262
  have _h758 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic67 _ _ _ Shared02.fact326 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact340 : ¬(Finite (sp35)) :=
  have _h761 : Nonempty TopologyByExample.Tangora := condition262
  have _h762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic67 _ _ _ Shared02.fact314 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact341 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact342 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic17 _ _ fact341 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact343 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic1 _ _ fact342 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact344 : ¬(Countable (sp35)) :=
  have _h769 : Nonempty TopologyByExample.Tangora := condition262
  have _h770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic70 _ _ _ fact343 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact345 : FirstCountableTopology (sp35) :=
  propLogic29 _ _ _ fact298 Shared02.fact315 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact346 : ¬(SecondCountableTopology (sp35)) :=
  have _h775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic40 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact347 : ¬(BaireSpace (sp35)) :=
  have _h778 : Nonempty TopologyByExample.Tangora := condition262
  have _h779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition316
  propLogic68 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact348 : T0Space (sp35) :=
  propLogic29 _ _ _ fact311 Shared02.fact320 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact349 : TopologyByExample.TDSpace (sp42) :=
  propLogic29 _ _ _ fact314 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact350 : T1Space (sp42) :=
  propLogic29 _ _ _ fact248 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h788 : Nonempty TopologyByExample.Tangora := condition262
  have _h789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic71 _ _ _ Shared03.fact482 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact352 : ¬(T2Space (sp42)) :=
  have _h792 : Nonempty TopologyByExample.Tangora := condition262
  have _h793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact500 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact353 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h796 : Nonempty TopologyByExample.Tangora := condition262
  have _h797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact442 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h800 : Nonempty TopologyByExample.Tangora := condition262
  have _h801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact440 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact355 : ¬(Finite (sp42)) :=
  have _h804 : Nonempty TopologyByExample.Tangora := condition262
  have _h805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact475 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact356 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic43 _ _ fact243 («conditional_rule.open-extension-t-d» (X := (sp15)))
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
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact360 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h816 : Nonempty (sp15) := condition358
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact361 : ¬(T2Space (sp2)) :=
  have _h819 : Nonempty (sp15) := condition358
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact362 : TopologyByExample.DSpace (sp2) :=
  propLogic45 _ _ fact251 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact363 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic45 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact364 : TopologyByExample.SoberSpace (sp2) :=
  propLogic45 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact365 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic43 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact366 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic43 _ _ fact265 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact367 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic43 _ _ fact267 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact368 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic43 _ _ fact269 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact369 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic43 _ _ fact276 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact370 : CompactSpace (sp2) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact371 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic43 _ _ fact283 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact372 : ¬(PrespectralSpace (sp2)) :=
  propLogic43 _ _ fact289 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact373 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic43 _ _ fact291 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic43 _ _ fact293 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h848 : Nonempty (sp15) := condition358
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact376 : ¬(Finite (sp2)) :=
  propLogic43 _ _ fact295 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact377 : ¬(Countable (sp2)) :=
  propLogic43 _ _ fact297 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact378 : FirstCountableTopology (sp2) :=
  propLogic45 _ _ fact300 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact379 : ¬(SecondCountableTopology (sp2)) :=
  propLogic43 _ _ fact306 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact380 : ¬(BaireSpace (sp2)) :=
  propLogic43 _ _ fact310 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact381 : T0Space (sp2) :=
  propLogic45 _ _ fact313 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact382 : TopologyByExample.TDSpace (sp19) :=
  propLogic45 _ _ fact349 («conditional_rule.open-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition383 : Nonempty (sp42) := by
  have h866 : Nonempty TopologyByExample.Tangora := condition262
  let : Nonempty TopologyByExample.Tangora := h866
  have h867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h867
  have h865 : Nonempty (sp42) := inferInstance
  exact h865
private theorem fact384 : ¬(T1Space (sp19)) :=
  have _h868 : Nonempty (sp42) := condition383
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp42)))
private theorem fact385 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h871 : Nonempty (sp42) := condition383
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp42)))
private theorem fact386 : ¬(T2Space (sp19)) :=
  have _h874 : Nonempty (sp42) := condition383
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp42)))
private theorem fact387 : TopologyByExample.DSpace (sp19) :=
  propLogic45 _ _ fact250 («conditional_rule.open-extension-d-space» (X := (sp42)))
private theorem fact388 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic45 _ _ fact258 («conditional_rule.open-extension-well-filtered» (X := (sp42)))
private theorem fact389 : TopologyByExample.SoberSpace (sp19) :=
  propLogic45 _ _ fact257 («conditional_rule.open-extension-sober» (X := (sp42)))
private theorem fact390 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic43 _ _ fact353 («conditional_rule.open-extension-alexandrov» (X := (sp42)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic43 _ _ fact264 («conditional_rule.open-extension-scott» (X := (sp42)))
private theorem fact392 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic43 _ _ fact266 («conditional_rule.open-extension-b-space» (X := (sp42)))
private theorem fact393 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic43 _ _ fact268 («conditional_rule.open-extension-c-space» (X := (sp42)))
private theorem fact394 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic43 _ _ fact275 («conditional_rule.open-extension-core-compact» (X := (sp42)))
private theorem fact395 : CompactSpace (sp19) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp42)))
private theorem fact396 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic43 _ _ fact282 («conditional_rule.open-extension-locally-compact» (X := (sp42)))
private theorem fact397 : ¬(PrespectralSpace (sp19)) :=
  propLogic43 _ _ fact288 («conditional_rule.open-extension-compact-open-basis» (X := (sp42)))
private theorem fact398 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic43 _ _ fact290 («conditional_rule.open-extension-coherent» (X := (sp42)))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic43 _ _ fact292 («conditional_rule.open-extension-noetherian» (X := (sp42)))
private theorem fact400 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h903 : Nonempty (sp42) := condition383
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact401 : ¬(Finite (sp19)) :=
  propLogic43 _ _ fact355 («conditional_rule.open-extension-finite» (X := (sp42)))
private theorem fact402 : ¬(Countable (sp19)) :=
  propLogic43 _ _ fact296 («conditional_rule.open-extension-countable» (X := (sp42)))
private theorem fact403 : FirstCountableTopology (sp19) :=
  propLogic45 _ _ fact299 («conditional_rule.open-extension-first-countable» (X := (sp42)))
private theorem fact404 : ¬(SecondCountableTopology (sp19)) :=
  propLogic43 _ _ fact305 («conditional_rule.open-extension-second-countable» (X := (sp42)))
private theorem fact405 : ¬(BaireSpace (sp19)) :=
  propLogic43 _ _ fact309 («conditional_rule.open-extension-baire» (X := (sp42)))
private theorem fact406 : T0Space (sp19) :=
  propLogic45 _ _ fact312 («conditional_rule.open-extension-t0» (X := (sp42)))
private theorem fact407 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact408 : ¬(T1Space (sp48)) :=
  propLogic56 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact410 : ¬(T2Space (sp48)) :=
  propLogic56 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact411 : TopologyByExample.DSpace (sp48) :=
  propLogic77 _ _ _ Shared03.fact407 fact249 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact412 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact413 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic77 _ _ _ Shared03.fact409 fact412 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact414 : TopologyByExample.SoberSpace (sp48) :=
  propLogic77 _ _ _ Shared03.fact408 fact256 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact415 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic56 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic61 _ _ _ fact327 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic61 _ _ _ fact330 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic61 _ _ _ fact329 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic61 _ _ _ fact274 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact420 : ¬(CompactSpace (sp48)) :=
  propLogic61 _ _ _ fact279 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact421 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic61 _ _ _ fact273 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact422 : ¬(PrespectralSpace (sp48)) :=
  propLogic61 _ _ _ fact287 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact423 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact424 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic77 _ _ _ Shared03.fact806 fact423 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact425 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic61 _ _ _ fact425 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic56 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact428 : ¬(Finite (sp48)) :=
  propLogic56 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact429 : ¬(Countable (sp48)) :=
  propLogic61 _ _ _ fact343 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact430 : FirstCountableTopology (sp48) :=
  propLogic77 _ _ _ Shared03.fact426 fact298 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact431 : ¬(SecondCountableTopology (sp48)) :=
  propLogic61 _ _ _ fact304 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact432 : ¬(BaireSpace (sp48)) :=
  propLogic61 _ _ _ fact308 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact433 : T0Space (sp48) :=
  propLogic77 _ _ _ Shared03.fact397 fact311 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact434 : TopologyByExample.TDSpace (sp61) :=
  propLogic29 _ _ _ fact314 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact435 : ¬(T1Space (sp61)) :=
  have _h974 : Nonempty TopologyByExample.Tangora := condition262
  have _h975 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact436 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h978 : Nonempty TopologyByExample.Tangora := condition262
  have _h979 : Nonempty Prop := condition213
  propLogic71 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact437 : ¬(T2Space (sp61)) :=
  have _h982 : Nonempty TopologyByExample.Tangora := condition262
  have _h983 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact438 : TopologyByExample.DSpace (sp61) :=
  propLogic29 _ _ _ fact249 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact439 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h988 : Nonempty TopologyByExample.Tangora := condition262
  have _h989 : Nonempty Prop := condition213
  propLogic123 _ _ _ _ _ fact412 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact440 : TopologyByExample.SoberSpace (sp61) :=
  propLogic29 _ _ _ fact256 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h994 : Nonempty TopologyByExample.Tangora := condition262
  have _h995 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact325 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h998 : Nonempty TopologyByExample.Tangora := condition262
  have _h999 : Nonempty Prop := condition213
  propLogic73 _ _ _ _ _ fact327 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1002 : Nonempty TopologyByExample.Tangora := condition262
  have _h1003 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact330 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1006 : Nonempty TopologyByExample.Tangora := condition262
  have _h1007 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact329 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1010 : Nonempty TopologyByExample.Tangora := condition262
  have _h1011 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact274 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact446 : ¬(CompactSpace (sp61)) :=
  have _h1014 : Nonempty TopologyByExample.Tangora := condition262
  have _h1015 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact279 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact447 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1018 : Nonempty TopologyByExample.Tangora := condition262
  have _h1019 : Nonempty Prop := condition213
  propLogic99 _ _ _ fact273 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact448 : ¬(PrespectralSpace (sp61)) :=
  have _h1022 : Nonempty TopologyByExample.Tangora := condition262
  have _h1023 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact287 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact449 : TopologyByExample.CoherentSpace (sp61) :=
  have _h1026 : Nonempty TopologyByExample.Tangora := condition262
  have _h1027 : Nonempty Prop := condition213
  propLogic124 _ _ _ _ _ fact423 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact450 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1030 : Nonempty TopologyByExample.Tangora := condition262
  have _h1031 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact425 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact451 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact452 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic6 _ _ _ fact206 fact451 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1038 : Nonempty TopologyByExample.Tangora := condition262
  have _h1039 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact452 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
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
  have h1043 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic47 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact454 fact323 h1044
  exact h1043
private theorem fact456 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic13 _ _ _ fact248 fact455 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact457 : ¬(Finite (sp61)) :=
  have _h1046 : Nonempty TopologyByExample.Tangora := condition262
  have _h1047 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact456 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact458 : ¬(Countable (sp61)) :=
  have _h1050 : Nonempty TopologyByExample.Tangora := condition262
  have _h1051 : Nonempty Prop := condition213
  propLogic70 _ _ _ fact343 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact459 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact460 : FirstCountableTopology Prop :=
  propLogic3 _ _ fact459 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact461 : FirstCountableTopology (sp61) :=
  propLogic29 _ _ _ fact298 fact460 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact462 : ¬(SecondCountableTopology (sp61)) :=
  have _h1060 : Nonempty Prop := condition213
  propLogic40 _ _ fact304 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact463 : ¬(BaireSpace (sp61)) :=
  have _h1063 : Nonempty TopologyByExample.Tangora := condition262
  have _h1064 : Nonempty Prop := condition213
  propLogic68 _ _ _ _ _ _ _ fact308 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact464 : T0Space (sp61) :=
  propLogic29 _ _ _ fact311 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact465 : TopologyByExample.TDSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact68 Shared01.fact683 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact466 : ¬(T1Space (sp32)) :=
  propLogic56 _ _ _ Shared03.fact69 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact467 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact66 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact468 : ¬(T2Space (sp32)) :=
  propLogic56 _ _ _ Shared03.fact70 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact469 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact60 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact470 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact65 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact471 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact67 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact472 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic61 _ _ _ Shared01.fact667 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact473 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact61 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact474 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact668 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact475 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact476 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact674 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact477 : CompactSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact48 Shared01.fact672 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact478 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact479 : ¬(PrespectralSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact673 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact480 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic77 _ _ _ Shared03.fact47 Shared01.fact671 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact482 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic56 _ _ _ Shared03.fact71 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact483 : ¬(Finite (sp32)) :=
  propLogic56 _ _ _ Shared03.fact62 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact484 : ¬(Countable (sp32)) :=
  propLogic56 _ _ _ Shared03.fact59 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact485 : FirstCountableTopology (sp32) :=
  propLogic77 _ _ _ Shared03.fact63 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact486 : ¬(SecondCountableTopology (sp32)) :=
  propLogic56 _ _ _ Shared03.fact54 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact487 : ¬(BaireSpace (sp32)) :=
  propLogic61 _ _ _ Shared01.fact669 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact488 : T0Space (sp32) :=
  propLogic77 _ _ _ Shared03.fact64 Shared01.fact684 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact489 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic43 _ _ fact407 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition490 : Nonempty (sp48) := by
  have h1120 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  let : Nonempty TopologyByExample.NatTopScottSpace := h1120
  have h1119 : Nonempty (sp48) := inferInstance
  exact h1119
private theorem fact491 : ¬(T1Space (sp26)) :=
  have _h1121 : Nonempty (sp48) := condition490
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact492 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h1124 : Nonempty (sp48) := condition490
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact493 : ¬(T2Space (sp26)) :=
  have _h1127 : Nonempty (sp48) := condition490
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact494 : TopologyByExample.DSpace (sp26) :=
  propLogic45 _ _ fact411 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact495 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic45 _ _ fact413 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact496 : TopologyByExample.SoberSpace (sp26) :=
  propLogic45 _ _ fact414 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact497 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic43 _ _ fact415 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact498 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic43 _ _ fact416 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact499 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic43 _ _ fact417 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact500 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic43 _ _ fact418 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact501 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic43 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact502 : CompactSpace (sp26) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact503 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic43 _ _ fact421 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact504 : ¬(PrespectralSpace (sp26)) :=
  propLogic43 _ _ fact422 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact505 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic45 _ _ fact424 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact506 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic43 _ _ fact426 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact507 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h1156 : Nonempty (sp48) := condition490
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact508 : ¬(Finite (sp26)) :=
  propLogic43 _ _ fact428 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact509 : ¬(Countable (sp26)) :=
  propLogic43 _ _ fact429 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact510 : FirstCountableTopology (sp26) :=
  propLogic45 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact511 : ¬(SecondCountableTopology (sp26)) :=
  propLogic43 _ _ fact431 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact512 : ¬(BaireSpace (sp26)) :=
  propLogic43 _ _ fact432 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact513 : T0Space (sp26) :=
  propLogic45 _ _ fact433 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact514 : TopologyByExample.TDSpace (sp55) :=
  propLogic37 _ _ fact314 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact515 : ¬(T1Space (sp55)) :=
  have _h1173 : Nonempty TopologyByExample.Tangora := condition262
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1176 : Nonempty TopologyByExample.Tangora := condition262
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(T2Space (sp55)) :=
  have _h1179 : Nonempty TopologyByExample.Tangora := condition262
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact518 : TopologyByExample.DSpace (sp55) :=
  propLogic37 _ _ fact249 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact519 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic37 _ _ fact412 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact520 : TopologyByExample.SoberSpace (sp55) :=
  propLogic37 _ _ fact256 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact521 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic38 _ _ fact325 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic38 _ _ fact327 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic38 _ _ fact330 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic38 _ _ fact329 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic38 _ _ fact274 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact526 : CompactSpace (sp55) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact527 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic38 _ _ fact273 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact528 : ¬(PrespectralSpace (sp55)) :=
  propLogic38 _ _ fact287 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact529 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic37 _ _ fact423 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic38 _ _ fact425 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h1208 : Nonempty TopologyByExample.Tangora := condition262
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact532 : ¬(Finite (sp55)) :=
  propLogic38 _ _ fact456 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact533 : ¬(Countable (sp55)) :=
  propLogic38 _ _ fact343 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact534 : FirstCountableTopology (sp55) :=
  propLogic37 _ _ fact298 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact535 : ¬(SecondCountableTopology (sp55)) :=
  propLogic38 _ _ fact304 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact536 : ¬(BaireSpace (sp55)) :=
  propLogic38 _ _ fact308 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact537 : T0Space (sp55) :=
  propLogic37 _ _ fact311 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact538 : TopologyByExample.TDSpace (sp63) :=
  propLogic27 _ _ _ Shared02.fact805 Shared03.fact650 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact539 : T1Space (sp63) :=
  propLogic27 _ _ _ Shared02.fact797 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact540 : T2Space (sp63) :=
  propLogic27 _ _ _ Shared02.fact788 Shared03.fact615 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact541 : TopologyByExample.KCSpace (sp63) :=
  propLogic3 _ _ fact540 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp63)))
private theorem fact542 : TopologyByExample.DSpace (sp63) :=
  propLogic27 _ _ _ Shared02.fact798 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact543 : TopologyByExample.SoberSpace (sp63) :=
  propLogic27 _ _ _ Shared02.fact803 Shared03.fact647 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact544 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic4 _ _ fact543 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition545 : Nonempty ℚ := by
  have h1237 : Nonempty ℚ := inferInstance
  exact h1237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition546 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1240 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1240
  have h1241 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1240
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1241
  have h1239 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1240
    let h_infinite := h1241
    exact (inferInstance))
  exact h1239
private theorem fact547 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1238 : Nonempty ℚ := condition545
  have _h1242 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic16 _ _ _ Shared01.fact634 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1245 : Nonempty ℚ := condition545
  have _h1246 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic125 _ _ _ _ _ Shared01.fact662 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1249 : Nonempty ℚ := condition545
  have _h1250 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic16 _ _ _ Shared01.fact636 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1253 : Nonempty ℚ := condition545
  have _h1254 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic16 _ _ _ Shared01.fact635 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1257 : Nonempty ℚ := condition545
  have _h1258 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic16 _ _ _ Shared01.fact655 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact552 : ¬(CompactSpace (sp63)) :=
  have _h1261 : Nonempty ℚ := condition545
  have _h1262 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic126 _ _ _ Shared03.fact625 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact553 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1265 : Nonempty ℚ := condition545
  have _h1266 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic127 _ _ _ Shared02.fact790 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact554 : ¬(PrespectralSpace (sp63)) :=
  have _h1269 : Nonempty ℚ := condition545
  have _h1270 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic16 _ _ _ Shared01.fact647 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp63)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1275 : Nonempty ℚ := condition545
  have _h1276 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic126 _ _ _ Shared03.fact641 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact557 : ZeroDimensionalSpace (sp63) :=
  propLogic27 _ _ _ Shared01.fact666 Shared03.fact606 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact558 : ¬(Finite (sp63)) :=
  have _h1281 : Nonempty ℚ := condition545
  have _h1282 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic126 _ _ _ Shared03.fact624 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact559 : ¬(Countable (sp63)) :=
  have _h1285 : Nonempty ℚ := condition545
  have _h1286 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic126 _ _ _ Shared03.fact631 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact560 : FirstCountableTopology (sp63) :=
  propLogic27 _ _ _ Shared01.fact659 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact561 : ¬(SecondCountableTopology (sp63)) :=
  have _h1291 : Nonempty ℚ := condition545
  propLogic95 _ _ Shared03.fact645 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact562 : ¬(BaireSpace (sp63)) :=
  have _h1294 : Nonempty ℚ := condition545
  have _h1295 : Nonempty (WithDiscreteTopology ℝ) := condition546
  propLogic128 _ _ _ _ _ _ _ Shared02.fact791 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact563 : T0Space (sp63) :=
  propLogic27 _ _ _ Shared02.fact807 Shared03.fact649 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact564 : TopologyByExample.TDSpace (sp39) :=
  propLogic81 _ _ _ Shared02.fact805 Shared03.fact695 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp50)))
private theorem fact565 : ¬(T1Space (sp39)) :=
  propLogic80 _ _ _ Shared03.fact699 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp50)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact688 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact567 : ¬(T2Space (sp39)) :=
  propLogic80 _ _ _ Shared03.fact701 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp50)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact682 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact702 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp50)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact694 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp50)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic80 _ _ _ Shared03.fact661 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp50)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact691 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp50)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact662 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact668 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp50)))
private theorem fact575 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact576 : ¬(CompactSpace (sp39)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact577 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp50)))
private theorem fact578 : ¬(PrespectralSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact673 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp50)))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact670 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition580 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1334 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1334
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1333 : Nonempty TopologyByExample.Telophase := condition7
  have _h1335 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic70 _ _ _ Shared02.fact1073 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic80 _ _ _ fact581 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp50)))
private theorem fact583 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1340 : Nonempty TopologyByExample.Telophase := condition7
  have _h1341 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic67 _ _ _ Shared02.fact303 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic80 _ _ _ fact583 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp50)))
private theorem fact585 : ¬(Finite (sp50)) :=
  have _h1346 : Nonempty TopologyByExample.Telophase := condition7
  have _h1347 : Nonempty TopologyByExample.NatUpperSpace := condition580
  propLogic67 _ _ _ Shared03.fact686 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(Finite (sp39)) :=
  propLogic80 _ _ _ fact585 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp50)))
private theorem fact587 : ¬(Countable (sp39)) :=
  propLogic80 _ _ _ Shared03.fact681 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact588 : FirstCountableTopology (sp39) :=
  propLogic81 _ _ _ Shared01.fact659 Shared03.fact685 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact589 : SecondCountableTopology (sp50) :=
  propLogic29 _ _ _ Shared03.fact683 Shared03.fact535 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact590 : SecondCountableTopology (sp39) :=
  propLogic81 _ _ _ Shared01.fact663 fact589 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp50)))
private theorem fact591 : ¬(BaireSpace (sp39)) :=
  propLogic80 _ _ _ Shared03.fact664 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp50)))
private theorem fact592 : T0Space (sp39) :=
  propLogic81 _ _ _ Shared02.fact807 Shared03.fact697 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp50)))
private theorem fact593 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(T1Space (sp24)) :=
  propLogic67 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : ¬(T2Space (sp24)) :=
  propLogic67 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : TopologyByExample.DSpace (sp62) :=
  propLogic26 _ _ _ Shared02.fact730 Shared02.fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact598 : TopologyByExample.DSpace (sp24) :=
  propLogic76 _ _ _ fact597 Shared01.fact413 («conditional_rule.sum-d-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic67 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1388 : Nonempty TopologyByExample.Telophase := condition7
  have _h1389 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact655 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact606 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact605 («conditional_rule.sum-core-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : ¬(CompactSpace (sp62)) :=
  have _h1394 : Nonempty TopologyByExample.Telophase := condition7
  have _h1395 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact646 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact608 : ¬(CompactSpace (sp24)) :=
  propLogic70 _ _ _ fact607 («conditional_rule.sum-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1400 : Nonempty TopologyByExample.Telophase := condition7
  have _h1401 : Nonempty ℚ := condition545
  propLogic66 _ _ _ Shared02.fact790 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact610 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic70 _ _ _ fact609 («conditional_rule.sum-locally-compact» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : ¬(PrespectralSpace (sp62)) :=
  have _h1406 : Nonempty TopologyByExample.Telophase := condition7
  have _h1407 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact647 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact612 : ¬(PrespectralSpace (sp24)) :=
  propLogic70 _ _ _ fact611 («conditional_rule.sum-compact-open-basis» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(TopologyByExample.CoherentSpace (sp62)) :=
  have _h1412 : Nonempty TopologyByExample.Telophase := condition7
  have _h1413 : Nonempty ℚ := condition545
  propLogic60 _ _ _ _ _ Shared03.fact669 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact614 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic70 _ _ _ fact613 («conditional_rule.sum-coherent» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1418 : Nonempty TopologyByExample.Telophase := condition7
  have _h1419 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact660 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic70 _ _ _ fact615 («conditional_rule.sum-noetherian» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(Finite (sp24)) :=
  propLogic67 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : ¬(Countable (sp62)) :=
  have _h1428 : Nonempty TopologyByExample.Telophase := condition7
  have _h1429 : Nonempty ℚ := condition545
  propLogic56 _ _ _ Shared03.fact680 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact620 : ¬(Countable (sp24)) :=
  propLogic70 _ _ _ fact619 («conditional_rule.sum-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact621 : FirstCountableTopology (sp62) :=
  propLogic26 _ _ _ Shared03.fact684 Shared01.fact659 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact622 : FirstCountableTopology (sp24) :=
  propLogic76 _ _ _ fact621 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : SecondCountableTopology (sp62) :=
  propLogic26 _ _ _ Shared03.fact683 Shared01.fact663 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact624 : SecondCountableTopology (sp24) :=
  propLogic76 _ _ _ fact623 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact625 : ¬(BaireSpace (sp24)) :=
  propLogic67 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : T0Space (sp62) :=
  propLogic26 _ _ _ Shared03.fact696 Shared02.fact807 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact627 : T0Space (sp24) :=
  propLogic76 _ _ _ fact626 Shared01.fact424 («conditional_rule.sum-t0» (X := (sp62)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact628 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact747 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp47)))
private theorem fact629 : ¬(T1Space (sp36)) :=
  propLogic80 _ _ _ Shared02.fact751 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp47)))
private theorem fact630 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact740 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp47)))
private theorem fact631 : ¬(T2Space (sp36)) :=
  propLogic80 _ _ _ Shared02.fact753 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp47)))
private theorem fact632 : TopologyByExample.DSpace (sp36) :=
  propLogic81 _ _ _ Shared02.fact798 Shared02.fact731 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp47)))
private theorem fact633 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic81 _ _ _ Shared01.fact665 Shared02.fact754 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp47)))
private theorem fact634 : TopologyByExample.SoberSpace (sp36) :=
  propLogic81 _ _ _ Shared02.fact803 Shared02.fact746 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp47)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic80 _ _ _ Shared02.fact702 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp47)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact743 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp47)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact705 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp47)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact718 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp47)))
private theorem fact639 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp47)))
private theorem fact640 : ¬(CompactSpace (sp36)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp47)))
private theorem fact641 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp47)))
private theorem fact642 : ¬(PrespectralSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact725 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp47)))
private theorem fact643 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic80 _ _ _ Shared02.fact720 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp47)))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1480 : Nonempty TopologyByExample.Telophase := condition7
  have _h1481 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic70 _ _ _ Shared02.fact1073 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact645 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic80 _ _ _ fact644 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp47)))
private theorem fact646 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1486 : Nonempty TopologyByExample.Telophase := condition7
  have _h1487 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic67 _ _ _ Shared03.fact834 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic80 _ _ _ fact646 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp47)))
private theorem fact648 : ¬(Finite (sp47)) :=
  have _h1492 : Nonempty TopologyByExample.Telophase := condition7
  have _h1493 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic67 _ _ _ Shared03.fact817 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact649 : ¬(Finite (sp36)) :=
  propLogic80 _ _ _ fact648 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp47)))
private theorem fact650 : ¬(Countable (sp47)) :=
  have _h1498 : Nonempty TopologyByExample.Telophase := condition7
  have _h1499 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  propLogic70 _ _ _ Shared03.fact680 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact651 : ¬(Countable (sp36)) :=
  propLogic80 _ _ _ fact650 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp47)))
private theorem fact652 : FirstCountableTopology (sp36) :=
  propLogic81 _ _ _ Shared01.fact659 Shared02.fact737 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp47)))
private theorem fact653 : SecondCountableTopology (sp36) :=
  propLogic81 _ _ _ Shared01.fact663 Shared02.fact744 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp47)))
private theorem fact654 : ¬(BaireSpace (sp36)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp47)))
private theorem fact655 : T0Space (sp36) :=
  propLogic81 _ _ _ Shared02.fact807 Shared02.fact749 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp47)))
private theorem fact656 : TopologyByExample.TDSpace (sp62) :=
  propLogic26 _ _ _ Shared03.fact666 Shared02.fact805 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact657 : T1Space (sp62) :=
  propLogic26 _ _ _ Shared03.fact665 Shared02.fact797 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact658 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h1515 : Nonempty TopologyByExample.Telophase := condition7
  have _h1516 : Nonempty ℚ := condition545
  propLogic55 _ _ _ Shared02.fact1072 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact659 : ¬(T2Space (sp62)) :=
  have _h1519 : Nonempty TopologyByExample.Telophase := condition7
  have _h1520 : Nonempty ℚ := condition545
  propLogic56 _ _ _ Shared02.fact1074 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact660 : TopologyByExample.SoberSpace (sp62) :=
  propLogic26 _ _ _ Shared02.fact745 Shared02.fact803 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact661 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic4 _ _ fact660 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp62)))
private theorem fact662 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h1527 : Nonempty TopologyByExample.Telophase := condition7
  have _h1528 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact634 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact663 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h1531 : Nonempty TopologyByExample.Telophase := condition7
  have _h1532 : Nonempty ℚ := condition545
  propLogic63 _ _ _ _ _ Shared01.fact662 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact664 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1535 : Nonempty TopologyByExample.Telophase := condition7
  have _h1536 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact636 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact665 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1539 : Nonempty TopologyByExample.Telophase := condition7
  have _h1540 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact635 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1543 : Nonempty TopologyByExample.Telophase := condition7
  have _h1544 : Nonempty ℚ := condition545
  propLogic56 _ _ _ Shared02.fact1076 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact667 : ¬(Finite (sp62)) :=
  have _h1547 : Nonempty TopologyByExample.Telophase := condition7
  have _h1548 : Nonempty ℚ := condition545
  propLogic61 _ _ _ Shared01.fact658 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact668 : ¬(BaireSpace (sp62)) :=
  have _h1551 : Nonempty TopologyByExample.Telophase := condition7
  have _h1552 : Nonempty ℚ := condition545
  propLogic62 _ _ _ _ _ _ _ Shared02.fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact669 : TopologyByExample.TDSpace (sp18) :=
  propLogic45 _ _ fact564 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition670 : Nonempty (sp39) := by
  have h1558 : Nonempty ℚ := condition545
  let : Nonempty ℚ := h1558
  have h1557 : Nonempty (sp39) := inferInstance
  exact h1557
private theorem fact671 : ¬(T1Space (sp18)) :=
  have _h1559 : Nonempty (sp39) := condition670
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact672 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1562 : Nonempty (sp39) := condition670
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact673 : ¬(T2Space (sp18)) :=
  have _h1565 : Nonempty (sp39) := condition670
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact674 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic43 _ _ fact568 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact675 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic43 _ _ fact569 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact676 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic43 _ _ fact570 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact677 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic43 _ _ fact571 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact678 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic43 _ _ fact572 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact679 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic43 _ _ fact573 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact680 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic43 _ _ fact574 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact681 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic43 _ _ fact575 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact682 : CompactSpace (sp18) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact683 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic43 _ _ fact577 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact684 : ¬(PrespectralSpace (sp18)) :=
  propLogic43 _ _ fact578 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact685 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic43 _ _ fact579 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact686 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic43 _ _ fact582 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact687 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1594 : Nonempty (sp39) := condition670
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact688 : ¬(Finite (sp18)) :=
  propLogic43 _ _ fact586 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact689 : ¬(Countable (sp18)) :=
  propLogic43 _ _ fact587 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact690 : FirstCountableTopology (sp18) :=
  propLogic45 _ _ fact588 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact691 : SecondCountableTopology (sp18) :=
  propLogic45 _ _ fact590 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact692 : ¬(BaireSpace (sp18)) :=
  propLogic43 _ _ fact591 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact693 : T0Space (sp18) :=
  propLogic45 _ _ fact592 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact694 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic43 _ _ fact593 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition695 : Nonempty (sp62) := by
  have h1613 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h1613
  have h1614 : Nonempty ℚ := condition545
  let : Nonempty ℚ := h1614
  have h1612 : Nonempty (sp62) := inferInstance
  exact h1612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition696 : Nonempty (sp24) := by
  have h1615 : Nonempty (sp62) := condition695
  let : Nonempty (sp62) := h1615
  have h1611 : Nonempty (sp24) := inferInstance
  exact h1611
private theorem fact697 : ¬(T1Space (sp6)) :=
  have _h1616 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact698 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h1619 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact699 : ¬(T2Space (sp6)) :=
  have _h1622 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact700 : TopologyByExample.DSpace (sp6) :=
  propLogic45 _ _ fact598 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact701 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic43 _ _ fact599 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact702 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic43 _ _ fact600 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact703 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic43 _ _ fact601 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact704 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic43 _ _ fact602 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact705 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic43 _ _ fact603 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact706 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic43 _ _ fact604 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact707 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic43 _ _ fact606 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact708 : CompactSpace (sp6) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact709 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic43 _ _ fact610 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact710 : ¬(PrespectralSpace (sp6)) :=
  propLogic43 _ _ fact612 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact711 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic43 _ _ fact614 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact712 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic43 _ _ fact616 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact713 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h1651 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact714 : ¬(Finite (sp6)) :=
  propLogic43 _ _ fact618 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact715 : ¬(Countable (sp6)) :=
  propLogic43 _ _ fact620 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact716 : FirstCountableTopology (sp6) :=
  propLogic45 _ _ fact622 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact717 : SecondCountableTopology (sp6) :=
  propLogic45 _ _ fact624 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact718 : ¬(BaireSpace (sp6)) :=
  propLogic43 _ _ fact625 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact719 : T0Space (sp6) :=
  propLogic45 _ _ fact627 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact720 : TopologyByExample.TDSpace (sp46) :=
  propLogic45 _ _ fact656 («conditional_rule.open-extension-t-d» (X := (sp62)))
private theorem fact721 : TopologyByExample.TDSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact493 fact720 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact722 : ¬(T1Space (sp46)) :=
  have _h1671 : Nonempty (sp62) := condition695
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact723 : ¬(T1Space (sp28)) :=
  propLogic61 _ _ _ fact722 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact724 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic56 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact725 : ¬(T2Space (sp28)) :=
  propLogic56 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact726 : TopologyByExample.DSpace (sp46) :=
  propLogic45 _ _ fact597 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact727 : TopologyByExample.DSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact472 fact726 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact728 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact729 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic56 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact731 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact734 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic43 _ _ fact605 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact735 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic61 _ _ _ fact734 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact736 : CompactSpace (sp46) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact737 : CompactSpace (sp28) :=
  propLogic77 _ _ _ Shared03.fact458 fact736 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact738 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic43 _ _ fact609 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact739 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic61 _ _ _ fact738 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact740 : ¬(PrespectralSpace (sp46)) :=
  propLogic43 _ _ fact611 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact741 : ¬(PrespectralSpace (sp28)) :=
  propLogic61 _ _ _ fact740 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact742 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic43 _ _ fact613 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact743 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic61 _ _ _ fact742 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact744 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic43 _ _ fact615 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact745 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic61 _ _ _ fact744 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact746 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic56 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact747 : ¬(Finite (sp28)) :=
  propLogic56 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact748 : ¬(Countable (sp46)) :=
  propLogic43 _ _ fact619 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact749 : ¬(Countable (sp28)) :=
  propLogic61 _ _ _ fact748 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact750 : FirstCountableTopology (sp46) :=
  propLogic45 _ _ fact621 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact751 : FirstCountableTopology (sp28) :=
  propLogic77 _ _ _ Shared03.fact478 fact750 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact752 : SecondCountableTopology (sp46) :=
  propLogic45 _ _ fact623 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact753 : SecondCountableTopology (sp28) :=
  propLogic77 _ _ _ Shared03.fact477 fact752 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact754 : ¬(BaireSpace (sp28)) :=
  propLogic56 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact755 : T0Space (sp46) :=
  propLogic45 _ _ fact626 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact756 : T0Space (sp28) :=
  propLogic77 _ _ _ Shared03.fact496 fact755 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp46)))
private theorem fact757 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic43 _ _ fact628 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition758 : Nonempty (sp36) := by
  have h1744 : Nonempty ℚ := condition545
  let : Nonempty ℚ := h1744
  have h1743 : Nonempty (sp36) := inferInstance
  exact h1743
private theorem fact759 : ¬(T1Space (sp17)) :=
  have _h1745 : Nonempty (sp36) := condition758
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1748 : Nonempty (sp36) := condition758
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact761 : ¬(T2Space (sp17)) :=
  have _h1751 : Nonempty (sp36) := condition758
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact762 : TopologyByExample.DSpace (sp17) :=
  propLogic45 _ _ fact632 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact763 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic45 _ _ fact633 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact764 : TopologyByExample.SoberSpace (sp17) :=
  propLogic45 _ _ fact634 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact765 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic43 _ _ fact635 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic43 _ _ fact636 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact637 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact638 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact769 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic43 _ _ fact639 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact770 : CompactSpace (sp17) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact771 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic43 _ _ fact641 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact772 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ fact642 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact773 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic43 _ _ fact643 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact645 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1780 : Nonempty (sp36) := condition758
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact776 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact649 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact777 : ¬(Countable (sp17)) :=
  propLogic43 _ _ fact651 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact778 : FirstCountableTopology (sp17) :=
  propLogic45 _ _ fact652 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact779 : SecondCountableTopology (sp17) :=
  propLogic45 _ _ fact653 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact780 : ¬(BaireSpace (sp17)) :=
  propLogic43 _ _ fact654 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact781 : T0Space (sp17) :=
  propLogic45 _ _ fact655 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1795 : Nonempty (sp62) := condition695
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact783 : ¬(T2Space (sp46)) :=
  have _h1798 : Nonempty (sp62) := condition695
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact784 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic45 _ _ fact661 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact785 : TopologyByExample.SoberSpace (sp46) :=
  propLogic45 _ _ fact660 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact786 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic43 _ _ fact662 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact787 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic43 _ _ fact663 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact788 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic43 _ _ fact664 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact789 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic43 _ _ fact665 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1813 : Nonempty (sp62) := condition695
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact791 : ¬(Finite (sp46)) :=
  propLogic43 _ _ fact667 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact792 : ¬(BaireSpace (sp46)) :=
  propLogic43 _ _ fact668 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact793 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact794 : ¬(T1Space (sp43)) :=
  propLogic67 _ _ _ Shared03.fact393 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact795 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact383 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact796 : ¬(T2Space (sp43)) :=
  propLogic67 _ _ _ Shared03.fact394 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact797 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact917 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact798 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact924 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact799 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact925 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact800 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic70 _ _ _ Shared03.fact899 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact801 : TopologyByExample.ScottTopologySpace (sp43) :=
  propLogic76 _ _ _ Shared03.fact922 Shared03.fact388 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact802 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact902 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact803 : TopologyByExample.CSpace (sp43) :=
  propLogic76 _ _ _ Shared03.fact913 Shared03.fact371 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact804 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared03.fact915 Shared03.fact377 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact805 : ¬(CompactSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact910 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact806 : LocallyCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared03.fact914 Shared03.fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact807 : ¬(PrespectralSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact901 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact808 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact372 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact809 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact810 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic67 _ _ _ Shared03.fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact811 : ¬(Finite (sp43)) :=
  propLogic67 _ _ _ Shared03.fact380 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact812 : ¬(Countable (sp43)) :=
  propLogic70 _ _ _ Shared03.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact813 : FirstCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared03.fact919 Shared03.fact381 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact814 : SecondCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared03.fact897 Shared03.fact389 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact815 : ¬(BaireSpace (sp43)) :=
  propLogic70 _ _ _ Shared03.fact904 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact816 : T0Space (sp43) :=
  propLogic76 _ _ _ Shared03.fact896 Shared03.fact391 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact817 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact849 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition818 : Nonempty TopologyByExample.RealScottSpace := by
  have h1871 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1871
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition819 : Nonempty (sp34) := by
  have h1872 : Nonempty TopologyByExample.RealScottSpace := condition818
  let : Nonempty TopologyByExample.RealScottSpace := h1872
  have h1873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1873
  have h1870 : Nonempty (sp34) := inferInstance
  exact h1870
private theorem fact820 : ¬(T1Space (sp16)) :=
  have _h1874 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact821 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1877 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact822 : ¬(T2Space (sp16)) :=
  have _h1880 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact823 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact834 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact854 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact825 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact847 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact826 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic43 _ _ Shared00.fact818 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact827 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic43 _ _ Shared00.fact842 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact828 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact819 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact829 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact822 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact830 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic45 _ _ Shared00.fact831 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact831 : CompactSpace (sp16) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact832 : LocallyCompactSpace (sp16) :=
  propLogic45 _ _ Shared00.fact840 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact833 : ¬(PrespectralSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact827 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact834 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact823 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact835 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact841 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact836 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1909 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact837 : ¬(Finite (sp16)) :=
  propLogic43 _ _ Shared00.fact835 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact838 : ¬(Countable (sp16)) :=
  propLogic43 _ _ Shared00.fact832 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact839 : FirstCountableTopology (sp16) :=
  propLogic45 _ _ Shared00.fact838 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact840 : SecondCountableTopology (sp16) :=
  propLogic45 _ _ Shared00.fact843 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact841 : ¬(BaireSpace (sp16)) :=
  propLogic43 _ _ Shared00.fact821 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact842 : T0Space (sp16) :=
  propLogic45 _ _ Shared00.fact850 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact843 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact844 : ¬(T1Space (sp30)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact845 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact846 : ¬(T2Space (sp30)) :=
  propLogic80 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact847 : TopologyByExample.DSpace (sp30) :=
  propLogic81 _ _ _ Shared02.fact730 Shared01.fact413 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact848 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact849 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact850 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic80 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact851 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact852 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact853 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact854 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic81 _ _ _ Shared03.fact675 Shared01.fact410 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact855 : CompactSpace (sp30) :=
  propLogic81 _ _ _ Shared03.fact671 Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact856 : LocallyCompactSpace (sp30) :=
  propLogic81 _ _ _ Shared03.fact674 Shared01.fact419 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact857 : ¬(PrespectralSpace (sp30)) :=
  propLogic79 _ _ _ Shared03.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact858 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic79 _ _ _ Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact859 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic79 _ _ _ Shared02.fact1073 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact860 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact861 : ¬(Finite (sp30)) :=
  propLogic80 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact862 : ¬(Countable (sp30)) :=
  propLogic79 _ _ _ Shared03.fact680 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact863 : FirstCountableTopology (sp30) :=
  propLogic81 _ _ _ Shared03.fact684 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact864 : SecondCountableTopology (sp30) :=
  propLogic81 _ _ _ Shared03.fact683 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact865 : ¬(BaireSpace (sp30)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact866 : T0Space (sp30) :=
  propLogic81 _ _ _ Shared03.fact696 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact867 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic43 _ _ fact793 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition868 : Nonempty (sp43) := by
  have h1975 : Nonempty TopologyByExample.RealScottSpace := condition818
  let : Nonempty TopologyByExample.RealScottSpace := h1975
  have h1974 : Nonempty (sp43) := inferInstance
  exact h1974
private theorem fact869 : ¬(T1Space (sp21)) :=
  have _h1976 : Nonempty (sp43) := condition868
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact870 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1979 : Nonempty (sp43) := condition868
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact871 : ¬(T2Space (sp21)) :=
  have _h1982 : Nonempty (sp43) := condition868
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact872 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic43 _ _ fact797 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact873 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact798 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact874 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact799 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact875 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact800 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact876 : TopologyByExample.ScottTopologySpace (sp21) :=
  propLogic45 _ _ fact801 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact877 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact802 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact878 : TopologyByExample.CSpace (sp21) :=
  propLogic45 _ _ fact803 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact879 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic45 _ _ fact804 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact880 : CompactSpace (sp21) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact881 : LocallyCompactSpace (sp21) :=
  propLogic45 _ _ fact806 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact882 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact807 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact883 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact808 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact884 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact809 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact885 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2011 : Nonempty (sp43) := condition868
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact886 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact811 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact887 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact812 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact888 : FirstCountableTopology (sp21) :=
  propLogic45 _ _ fact813 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact889 : SecondCountableTopology (sp21) :=
  propLogic45 _ _ fact814 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact890 : ¬(BaireSpace (sp21)) :=
  propLogic43 _ _ fact815 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact891 : T0Space (sp21) :=
  propLogic45 _ _ fact816 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact892 : TopologyByExample.TDSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact167 fact209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition893 : Nonempty TopologyByExample.ErdosSpace := by
  have h2028 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h2028
private theorem fact894 : ¬(T1Space (sp59)) :=
  have _h2029 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2030 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact211 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact895 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2033 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2034 : Nonempty Prop := condition213
  propLogic71 _ _ _ fact216 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact896 : ¬(T2Space (sp59)) :=
  have _h2037 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2038 : Nonempty Prop := condition213
  propLogic67 _ _ _ fact218 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact897 : TopologyByExample.DSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact163 fact222 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact898 : TopologyByExample.WellFilteredSpace (sp59) :=
  have _h2043 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2044 : Nonempty Prop := condition213
  propLogic123 _ _ _ _ _ Shared01.fact170 fact207 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact899 : TopologyByExample.SoberSpace (sp59) :=
  propLogic29 _ _ _ Shared01.fact160 fact220 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact900 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2049 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2050 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact145 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact901 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2053 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2054 : Nonempty Prop := condition213
  propLogic73 _ _ _ _ _ Shared01.fact168 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact902 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2057 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2058 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact148 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact903 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2061 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2062 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact157 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact904 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h2065 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2066 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact161 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact905 : ¬(CompactSpace (sp59)) :=
  have _h2069 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2070 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact159 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact906 : ¬(LocallyCompactSpace (sp59)) :=
  have _h2073 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2074 : Nonempty Prop := condition213
  propLogic99 _ _ _ Shared01.fact156 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact907 : ¬(PrespectralSpace (sp59)) :=
  have _h2077 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2078 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact147 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact908 : TopologyByExample.CoherentSpace (sp59) :=
  have _h2081 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2082 : Nonempty Prop := condition213
  propLogic124 _ _ _ _ _ Shared01.fact158 fact207 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact909 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h2085 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2086 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact166 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2089 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2090 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact143 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact911 : ¬(Finite (sp59)) :=
  have _h2093 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2094 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact164 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact912 : ¬(Countable (sp59)) :=
  have _h2097 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2098 : Nonempty Prop := condition213
  propLogic70 _ _ _ Shared01.fact162 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact913 : FirstCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared01.fact165 fact460 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact914 : SecondCountableTopology (sp59) :=
  propLogic29 _ _ _ Shared01.fact152 fact459 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact915 : ¬(BaireSpace (sp59)) :=
  have _h2105 : Nonempty TopologyByExample.ErdosSpace := condition893
  have _h2106 : Nonempty Prop := condition213
  propLogic68 _ _ _ _ _ _ _ Shared01.fact151 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact916 : T0Space (sp59) :=
  propLogic29 _ _ _ Shared01.fact169 fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact917 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact927 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact918 : ¬(T1Space (sp49)) :=
  have _h2113 : Nonempty TopologyByExample.RealScottSpace := condition818
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact919 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2116 : Nonempty TopologyByExample.RealScottSpace := condition818
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact920 : ¬(T2Space (sp49)) :=
  have _h2119 : Nonempty TopologyByExample.RealScottSpace := condition818
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact921 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact917 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact922 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact924 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact923 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact925 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact924 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic38 _ _ Shared03.fact899 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact925 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic37 _ _ Shared03.fact922 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact926 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact902 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact927 : TopologyByExample.CSpace (sp49) :=
  propLogic37 _ _ Shared03.fact913 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact928 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic37 _ _ Shared03.fact915 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact929 : CompactSpace (sp49) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact930 : LocallyCompactSpace (sp49) :=
  propLogic37 _ _ Shared03.fact914 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact931 : ¬(PrespectralSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact901 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact932 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic37 _ _ Shared03.fact907 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic38 _ _ Shared02.fact833 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2148 : Nonempty TopologyByExample.RealScottSpace := condition818
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact935 : ¬(Finite (sp49)) :=
  propLogic38 _ _ Shared02.fact829 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact936 : ¬(Countable (sp49)) :=
  propLogic38 _ _ Shared03.fact898 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact937 : FirstCountableTopology (sp49) :=
  propLogic37 _ _ Shared03.fact919 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact938 : SecondCountableTopology (sp49) :=
  propLogic37 _ _ Shared03.fact897 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact939 : ¬(BaireSpace (sp49)) :=
  propLogic38 _ _ Shared03.fact904 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact940 : T0Space (sp49) :=
  propLogic37 _ _ Shared03.fact896 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact941 : T1Space (ℕ → ℚ) :=
  propLogic37 _ _ Shared02.fact797 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact942 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact941 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact943 : T2Space (ℕ → ℚ) :=
  propLogic37 _ _ Shared02.fact788 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact944 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact945 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact941 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact946 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact947 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact943 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact948 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact949 : ¬(Subsingleton ℚ) :=
  have _h2181 : Nonempty ℚ := condition545
  propLogic1 _ _ fact948 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact950 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic2 _ _ _ Shared02.fact785 fact949 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact951 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic10 _ _ _ Shared02.fact788 fact950 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact952 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic41 _ _ _ fact951 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact953 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact952 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact954 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact942 fact953 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact955 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared01.fact646 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact956 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact957 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact958 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact957 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact959 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic9 _ _ _ fact947 fact956 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact960 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic38 _ _ Shared01.fact646 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact961 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact956 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact962 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact960 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact964 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic37 _ _ Shared01.fact666 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact965 : ¬(Finite (ℕ → ℚ)) :=
  propLogic1 _ _ fact960 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact966 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic98 _ _ Shared01.fact646 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact967 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact966 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact968 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic37 _ _ Shared01.fact659 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact969 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic37 _ _ Shared01.fact663 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact970 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic44 _ _ _ _ Shared02.fact785 Shared02.fact797 fact948 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact971 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic40 _ _ fact970 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition972 : Nonempty (ℕ → ℚ) := by
  have h2224 : Nonempty (ℕ → ℚ) := inferInstance
  exact h2224
private theorem fact973 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h2225 : Nonempty (ℕ → ℚ) := condition972
  propLogic0 _ _ fact971 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact974 : T0Space (ℕ → ℚ) :=
  propLogic37 _ _ Shared02.fact807 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact975 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic70 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact976 : ¬(T1Space (sp14)) :=
  propLogic70 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact977 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic70 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact978 : ¬(T2Space (sp14)) :=
  propLogic70 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact979 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact980 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic67 _ _ _ fact979 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact981 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic67 _ _ _ fact981 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact984 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic67 _ _ _ fact983 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact985 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic70 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact986 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic67 _ _ _ fact986 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact989 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic67 _ _ _ fact988 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact990 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic67 _ _ _ fact990 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact992 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact674 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact993 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic67 _ _ _ fact992 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact994 : CompactSpace (sp41) :=
  propLogic77 _ _ _ Shared03.fact518 Shared01.fact672 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact995 : CompactSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact415 fact994 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact996 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact997 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic67 _ _ _ fact996 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact998 : ¬(PrespectralSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact673 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact999 : ¬(PrespectralSpace (sp14)) :=
  propLogic67 _ _ _ fact998 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic77 _ _ _ Shared02.fact284 Shared01.fact671 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1001 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact806 fact1000 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1002 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic67 _ _ _ fact1002 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic70 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1005 : ¬(Finite (sp14)) :=
  propLogic70 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1006 : Countable (sp41) :=
  propLogic77 _ _ _ Shared03.fact526 Shared01.fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1007 : Countable (sp14) :=
  propLogic76 _ _ _ Shared03.fact424 fact1006 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1008 : FirstCountableTopology (sp41) :=
  propLogic77 _ _ _ Shared03.fact530 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1009 : FirstCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared03.fact426 fact1008 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1010 : SecondCountableTopology (sp41) :=
  propLogic77 _ _ _ Shared03.fact535 Shared01.fact681 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1011 : SecondCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared03.fact425 fact1010 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1012 : ¬(BaireSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1013 : ¬(BaireSpace (sp14)) :=
  propLogic67 _ _ _ fact1012 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1014 : T0Space (sp41) :=
  propLogic77 _ _ _ Shared03.fact538 Shared01.fact684 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1015 : T0Space (sp14) :=
  propLogic76 _ _ _ Shared03.fact397 fact1014 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact1016 : TopologyByExample.TDSpace (sp41) :=
  propLogic77 _ _ _ Shared03.fact539 Shared01.fact683 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1017 : ¬(T1Space (sp41)) :=
  propLogic56 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic56 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1019 : ¬(T2Space (sp41)) :=
  propLogic56 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1020 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic61 _ _ _ Shared01.fact667 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1021 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic56 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1022 : ¬(Finite (sp41)) :=
  propLogic56 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1023 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1024 : ¬(T1Space (sp27)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1025 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(T2Space (sp27)) :=
  propLogic80 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : TopologyByExample.DSpace (sp27) :=
  propLogic81 _ _ _ Shared01.fact676 Shared01.fact413 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic80 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1031 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic79 _ _ _ Shared01.fact674 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : CompactSpace (sp27) :=
  propLogic81 _ _ _ Shared01.fact672 Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic79 _ _ _ Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : ¬(PrespectralSpace (sp27)) :=
  propLogic79 _ _ _ Shared01.fact673 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic81 _ _ _ Shared01.fact671 Shared01.fact407 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic79 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : ¬(Finite (sp27)) :=
  propLogic80 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : Countable (sp27) :=
  propLogic81 _ _ _ Shared01.fact675 Shared01.fact411 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : FirstCountableTopology (sp27) :=
  propLogic81 _ _ _ Shared01.fact677 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : SecondCountableTopology (sp27) :=
  propLogic81 _ _ _ Shared01.fact681 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : ¬(BaireSpace (sp27)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : T0Space (sp27) :=
  propLogic81 _ _ _ Shared01.fact684 Shared01.fact424 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : TopologyByExample.TDSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact493 Shared01.fact683 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1048 : ¬(T1Space (sp56)) :=
  propLogic61 _ _ _ Shared01.fact686 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1049 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic56 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1050 : ¬(T2Space (sp56)) :=
  propLogic56 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1051 : TopologyByExample.DSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact472 Shared01.fact676 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1052 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1053 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1054 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic56 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1055 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1056 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1057 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1058 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact674 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1059 : CompactSpace (sp56) :=
  propLogic77 _ _ _ Shared03.fact458 Shared01.fact672 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1060 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1061 : ¬(PrespectralSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact673 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1062 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic77 _ _ _ Shared01.fact67 Shared01.fact671 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1063 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1064 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic56 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1065 : ¬(Finite (sp56)) :=
  propLogic56 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1066 : Countable (sp56) :=
  propLogic77 _ _ _ Shared03.fact449 Shared01.fact675 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1067 : FirstCountableTopology (sp56) :=
  propLogic77 _ _ _ Shared03.fact478 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1068 : SecondCountableTopology (sp56) :=
  propLogic77 _ _ _ Shared03.fact477 Shared01.fact681 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1069 : ¬(BaireSpace (sp56)) :=
  propLogic56 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1070 : T0Space (sp56) :=
  propLogic77 _ _ _ Shared03.fact496 Shared01.fact684 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1071 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1072 : ¬(T1Space (sp38)) :=
  propLogic56 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1073 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1074 : ¬(T2Space (sp38)) :=
  propLogic56 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1075 : TopologyByExample.DSpace (sp38) :=
  propLogic77 _ _ _ Shared03.fact407 Shared01.fact676 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1076 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic77 _ _ _ Shared03.fact409 Shared01.fact687 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1077 : TopologyByExample.SoberSpace (sp38) :=
  propLogic77 _ _ _ Shared03.fact408 Shared01.fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1078 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic56 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1079 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1080 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact668 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1081 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact670 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1082 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact674 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1083 : CompactSpace (sp38) :=
  propLogic77 _ _ _ Shared03.fact415 Shared01.fact672 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1084 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1085 : ¬(PrespectralSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact673 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1086 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic77 _ _ _ Shared03.fact806 Shared01.fact671 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1087 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact679 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1088 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic56 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1089 : ¬(Finite (sp38)) :=
  propLogic56 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1090 : Countable (sp38) :=
  propLogic77 _ _ _ Shared03.fact424 Shared01.fact675 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1091 : FirstCountableTopology (sp38) :=
  propLogic77 _ _ _ Shared03.fact426 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1092 : SecondCountableTopology (sp38) :=
  propLogic77 _ _ _ Shared03.fact425 Shared01.fact681 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1093 : ¬(BaireSpace (sp38)) :=
  propLogic61 _ _ _ Shared01.fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1094 : T0Space (sp38) :=
  propLogic77 _ _ _ Shared03.fact397 Shared01.fact684 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1095 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic43 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1096 : Nonempty (sp20) := by
  have h2473 : Nonempty TopologyByExample.RealScottSpace := condition818
  let : Nonempty TopologyByExample.RealScottSpace := h2473
  have h2472 : Nonempty (sp20) := inferInstance
  exact h2472
private theorem fact1097 : ¬(T1Space (sp3)) :=
  have _h2474 : Nonempty (sp20) := condition1096
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact1098 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2477 : Nonempty (sp20) := condition1096
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact1099 : ¬(T2Space (sp3)) :=
  have _h2480 : Nonempty (sp20) := condition1096
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact1100 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic43 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1101 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic43 _ _ fact41 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1102 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic43 _ _ fact42 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1103 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact43 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1104 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact44 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1105 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic43 _ _ fact45 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1106 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic43 _ _ fact46 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1107 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic45 _ _ fact48 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1108 : ¬(CompactSpace (sp3)) :=
  propLogic43 _ _ fact49 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1109 : LocallyCompactSpace (sp3) :=
  propLogic45 _ _ fact51 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1110 : ¬(PrespectralSpace (sp3)) :=
  propLogic43 _ _ fact52 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1111 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1112 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic43 _ _ fact54 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1113 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2509 : Nonempty (sp20) := condition1096
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact1114 : ¬(Finite (sp3)) :=
  propLogic43 _ _ fact56 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1115 : ¬(Countable (sp3)) :=
  propLogic43 _ _ fact57 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1116 : ¬(FirstCountableTopology (sp3)) :=
  propLogic43 _ _ fact58 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1117 : ¬(SecondCountableTopology (sp3)) :=
  propLogic43 _ _ fact59 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1118 : BaireSpace (sp3) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1119 : T0Space (sp3) :=
  propLogic45 _ _ fact61 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1120 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact516 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1121 : ¬(T1Space (sp10)) :=
  propLogic80 _ _ _ Shared02.fact519 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1122 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1123 : ¬(T2Space (sp10)) :=
  propLogic80 _ _ _ Shared02.fact521 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1124 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1125 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact522 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1126 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact514 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1127 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic80 _ _ _ Shared02.fact484 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1128 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact512 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1129 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact487 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1130 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact494 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1131 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact675 Shared02.fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1132 : CompactSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact671 Shared02.fact498 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1133 : LocallyCompactSpace (sp10) :=
  propLogic81 _ _ _ Shared03.fact674 Shared02.fact511 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1134 : ¬(PrespectralSpace (sp10)) :=
  propLogic79 _ _ _ Shared03.fact657 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1135 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic79 _ _ _ Shared03.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1136 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic79 _ _ _ Shared02.fact1073 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1137 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic80 _ _ _ Shared02.fact529 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1138 : ¬(Finite (sp10)) :=
  propLogic80 _ _ _ Shared02.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1139 : ¬(Countable (sp10)) :=
  propLogic80 _ _ _ Shared02.fact503 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1140 : ¬(FirstCountableTopology (sp10)) :=
  propLogic80 _ _ _ Shared02.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1141 : ¬(SecondCountableTopology (sp10)) :=
  propLogic80 _ _ _ Shared02.fact513 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1142 : BaireSpace (sp10) :=
  propLogic81 _ _ _ Shared02.fact706 Shared02.fact493 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1143 : T0Space (sp10) :=
  propLogic81 _ _ _ Shared03.fact696 Shared02.fact518 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp33)))
private theorem fact1144 : CompactSpace (sp51) :=
  propLogic29 _ _ _ Shared03.fact671 Shared02.fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1145 : TopologyByExample.TDSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact936 Shared03.fact494 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1146 : T1Space (sp37) :=
  propLogic29 _ _ _ Shared03.fact935 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1147 : Nonempty TopologyByExample.ThomasPlank := by
  have h2578 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  exact h2578
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2579 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2580 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic71 _ _ _ Shared03.fact482 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1149 : ¬(T2Space (sp37)) :=
  have _h2583 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2584 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact500 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1150 : TopologyByExample.DSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact954 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1151 : TopologyByExample.SoberSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact957 Shared03.fact545 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1152 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic4 _ _ fact1151 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp37)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp37)) :=
  have _h2593 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2594 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact442 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  have _h2597 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic72 _ _ _ _ _ Shared03.fact487 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp37)) :=
  have _h2601 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2602 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact447 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp37)) :=
  have _h2605 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2606 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact446 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1157 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact950 Shared03.fact468 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1158 : ¬(CompactSpace (sp37)) :=
  have _h2611 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2612 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic70 _ _ _ Shared03.fact943 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1159 : LocallyCompactSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact948 Shared03.fact467 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1160 : PrespectralSpace (sp37) :=
  propLogic29 _ _ _ Shared03.fact949 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  have _h2619 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2620 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic69 _ _ _ _ _ Shared03.fact456 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  have _h2623 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2624 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact485 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2627 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact440 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1164 : ¬(Finite (sp37)) :=
  have _h2631 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2632 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact475 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1165 : ¬(Countable (sp37)) :=
  have _h2635 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2636 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic67 _ _ _ Shared03.fact470 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1166 : ¬(FirstCountableTopology (sp37)) :=
  have _h2639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic40 _ _ Shared03.fact931 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1167 : ¬(SecondCountableTopology (sp37)) :=
  have _h2642 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic40 _ _ Shared03.fact956 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1168 : BaireSpace (sp37) :=
  have _h2645 : Nonempty TopologyByExample.ThomasPlank := condition1147
  have _h2646 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition263
  propLogic74 _ _ _ _ _ _ _ Shared03.fact940 Shared03.fact467 Shared03.fact546 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1169 : T0Space (sp37) :=
  propLogic29 _ _ _ Shared03.fact958 Shared03.fact497 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1170 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic79 _ _ _ Shared02.fact515 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1171 : ¬(T1Space (sp7)) :=
  propLogic80 _ _ _ Shared02.fact476 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact461 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1173 : ¬(T2Space (sp7)) :=
  propLogic80 _ _ _ Shared02.fact478 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1174 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact456 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1175 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact479 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1176 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact471 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1177 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic80 _ _ _ Shared02.fact433 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1178 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact464 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1179 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact434 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1180 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact441 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1181 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic81 _ _ _ Shared02.fact500 Shared02.fact453 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1182 : CompactSpace (sp7) :=
  propLogic81 _ _ _ Shared02.fact497 Shared02.fact445 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1183 : LocallyCompactSpace (sp7) :=
  propLogic81 _ _ _ Shared02.fact490 Shared02.fact462 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1184 : PrespectralSpace (sp7) :=
  propLogic81 _ _ _ Shared02.fact489 Shared02.fact448 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1185 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact442 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1186 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact463 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1187 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic80 _ _ _ Shared02.fact480 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1188 : ¬(Finite (sp7)) :=
  propLogic80 _ _ _ Shared02.fact457 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1189 : ¬(Countable (sp7)) :=
  propLogic80 _ _ _ Shared02.fact454 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1190 : ¬(FirstCountableTopology (sp7)) :=
  propLogic79 _ _ _ Shared02.fact481 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1191 : ¬(SecondCountableTopology (sp7)) :=
  propLogic80 _ _ _ Shared02.fact467 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1192 : BaireSpace (sp7) :=
  propLogic81 _ _ _ Shared01.fact723 Shared02.fact440 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1193 : T0Space (sp7) :=
  propLogic81 _ _ _ Shared02.fact517 Shared02.fact474 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1194 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2699 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2699
private theorem fact1195 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2700 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2701 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact482 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2704 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2705 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic63 _ _ _ _ _ Shared02.fact687 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2708 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2709 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact486 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2712 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2713 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact485 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1199 : CompactSpace (sp45) :=
  propLogic26 _ _ _ Shared03.fact373 Shared02.fact497 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1200 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h2718 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2719 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic56 _ _ _ Shared03.fact385 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1201 : ¬(Finite (sp45)) :=
  have _h2722 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2723 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic56 _ _ _ Shared03.fact380 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1202 : ¬(Countable (sp45)) :=
  have _h2726 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  have _h2727 : Nonempty TopologyByExample.SpecRealSpace := condition8
  propLogic61 _ _ _ Shared02.fact550 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1203 : ¬(SecondCountableTopology (sp45)) :=
  have _h2730 : Nonempty TopologyByExample.PosetTwoZeros := condition1194
  propLogic40 _ _ Shared02.fact564 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1204 : TopologyByExample.TDSpace (sp52) :=
  propLogic37 _ _ Shared03.fact936 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1205 : ¬(T1Space (sp52)) :=
  have _h2735 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1206 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2738 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1207 : ¬(T2Space (sp52)) :=
  have _h2741 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1208 : TopologyByExample.DSpace (sp52) :=
  propLogic37 _ _ Shared03.fact954 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1209 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ Shared03.fact934 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1210 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1209 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1211 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic37 _ _ fact1210 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1212 : TopologyByExample.SoberSpace (sp52) :=
  propLogic37 _ _ Shared03.fact957 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1213 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic40 _ _ Shared03.fact932 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1214 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic97 _ _ _ Shared03.fact955 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1215 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic38 _ _ Shared03.fact938 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1216 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic38 _ _ Shared03.fact937 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1217 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic37 _ _ Shared03.fact950 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1218 : ¬(CompactSpace (sp52)) :=
  propLogic38 _ _ Shared03.fact943 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1219 : LocallyCompactSpace (sp52) :=
  propLogic37 _ _ Shared03.fact948 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1220 : PrespectralSpace (sp52) :=
  propLogic37 _ _ Shared03.fact949 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1221 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1209 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1222 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic37 _ _ fact1221 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1223 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ Shared03.fact943 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1224 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic38 _ _ fact1223 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1225 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2778 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1226 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared03.fact956 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1227 : ¬(Finite (sp52)) :=
  propLogic38 _ _ fact1226 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1228 : ¬(Countable (sp52)) :=
  propLogic38 _ _ Shared03.fact953 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1229 : ¬(FirstCountableTopology (sp52)) :=
  propLogic38 _ _ Shared03.fact931 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1230 : ¬(SecondCountableTopology (sp52)) :=
  propLogic38 _ _ Shared03.fact956 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1231 : BaireSpace (sp52) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1232 : T0Space (sp52) :=
  propLogic37 _ _ Shared03.fact958 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1233 : TopologyByExample.TDSpace (sp53) :=
  propLogic37 _ _ Shared03.fact936 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1234 : ¬(T1Space (sp53)) :=
  have _h2797 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2800 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1236 : ¬(T2Space (sp53)) :=
  have _h2803 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1237 : TopologyByExample.DSpace (sp53) :=
  propLogic37 _ _ Shared03.fact954 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1238 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic37 _ _ fact1210 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1239 : TopologyByExample.SoberSpace (sp53) :=
  propLogic37 _ _ Shared03.fact957 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic38 _ _ Shared03.fact932 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic38 _ _ Shared03.fact955 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic38 _ _ Shared03.fact938 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic38 _ _ Shared03.fact937 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic37 _ _ Shared03.fact950 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1245 : CompactSpace (sp53) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1246 : LocallyCompactSpace (sp53) :=
  propLogic37 _ _ Shared03.fact948 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1247 : PrespectralSpace (sp53) :=
  propLogic37 _ _ Shared03.fact949 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1248 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic37 _ _ fact1221 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ fact1223 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2832 : Nonempty TopologyByExample.ThomasPlank := condition1147
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1251 : ¬(Finite (sp53)) :=
  propLogic38 _ _ fact1226 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1252 : ¬(Countable (sp53)) :=
  propLogic38 _ _ Shared03.fact953 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1253 : ¬(FirstCountableTopology (sp53)) :=
  propLogic38 _ _ Shared03.fact931 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1254 : ¬(SecondCountableTopology (sp53)) :=
  propLogic38 _ _ Shared03.fact956 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1255 : BaireSpace (sp53) :=
  propLogic37 _ _ Shared03.fact940 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1256 : T0Space (sp53) :=
  propLogic37 _ _ Shared03.fact958 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1257 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic43 _ _ fact593 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact1258 : ¬(T1Space (sp4)) :=
  have _h2849 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2852 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact1260 : ¬(T2Space (sp4)) :=
  have _h2855 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact1261 : TopologyByExample.DSpace (sp4) :=
  propLogic45 _ _ fact598 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1262 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic43 _ _ fact599 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1263 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic43 _ _ fact600 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic95 _ _ fact601 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic96 _ _ _ fact602 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic43 _ _ fact603 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic43 _ _ fact604 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1268 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic43 _ _ fact606 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1269 : ¬(CompactSpace (sp4)) :=
  propLogic43 _ _ fact608 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1270 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic43 _ _ fact610 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1271 : ¬(PrespectralSpace (sp4)) :=
  propLogic43 _ _ fact612 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic43 _ _ fact614 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic43 _ _ fact616 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2884 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact1275 : ¬(Finite (sp4)) :=
  propLogic43 _ _ fact618 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1276 : ¬(Countable (sp4)) :=
  propLogic43 _ _ fact620 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact1277 : FirstCountableTopology (sp4) :=
  propLogic45 _ _ fact622 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact1278 : SecondCountableTopology (sp4) :=
  propLogic45 _ _ fact624 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1279 : BaireSpace (sp4) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1280 : T0Space (sp4) :=
  propLogic45 _ _ fact627 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic38 _ _ fact694 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1282 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1281 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1283 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ fact711 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1283 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1285 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have _h2911 : Nonempty (sp24) := condition696
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp24)))
private theorem fact1287 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic40 _ _ fact1286 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1288 : ¬(T2Space (sp0)) :=
  propLogic19 _ _ _ fact1285 fact1287 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1289 : TopologyByExample.DSpace (sp0) :=
  propLogic37 _ _ fact700 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ fact701 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ fact702 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic40 _ _ fact703 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact704 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic38 _ _ fact705 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic38 _ _ fact706 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic38 _ _ fact707 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1297 : CompactSpace (sp0) :=
  propLogic37 _ _ fact708 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic38 _ _ fact709 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1299 : ¬(PrespectralSpace (sp0)) :=
  propLogic38 _ _ fact710 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic38 _ _ fact712 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1301 : PreconnectedSpace (sp0) :=
  propLogic3 _ _ fact1285 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1302 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1300 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp0)))
private theorem fact1303 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic11 _ _ _ fact1301 fact1302 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1304 : ¬(Finite (sp0)) :=
  propLogic38 _ _ fact714 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1305 : ¬(Countable (sp0)) :=
  propLogic38 _ _ fact715 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1306 : FirstCountableTopology (sp0) :=
  propLogic37 _ _ fact716 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1307 : SecondCountableTopology (sp0) :=
  propLogic37 _ _ fact717 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1308 : BaireSpace (sp0) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1309 : T0Space (sp0) :=
  propLogic37 _ _ fact719 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1310 : TopologyByExample.TDSpace (sp8) :=
  propLogic45 _ _ fact721 («conditional_rule.closed-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1311 : Nonempty (CofiniteTopology ℕ) := by
  have h2962 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2962
  have h2961 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2962
    exact (inferInstance))
  exact h2961
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1312 : Nonempty (sp28) := by
  have h2963 : Nonempty (CofiniteTopology ℕ) := condition1311
  let : Nonempty (CofiniteTopology ℕ) := h2963
  have h2960 : Nonempty (sp28) := inferInstance
  exact h2960
private theorem fact1313 : ¬(T1Space (sp8)) :=
  have _h2964 : Nonempty (sp28) := condition1312
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2967 : Nonempty (sp28) := condition1312
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1315 : ¬(T2Space (sp8)) :=
  have _h2970 : Nonempty (sp28) := condition1312
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1316 : TopologyByExample.DSpace (sp8) :=
  propLogic45 _ _ fact727 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1317 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic43 _ _ fact728 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1318 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic43 _ _ fact729 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic95 _ _ fact730 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic96 _ _ _ fact731 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic43 _ _ fact732 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic43 _ _ fact733 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1323 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic43 _ _ fact735 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1324 : CompactSpace (sp8) :=
  propLogic45 _ _ fact737 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1325 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic43 _ _ fact739 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1326 : ¬(PrespectralSpace (sp8)) :=
  propLogic43 _ _ fact741 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1327 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic43 _ _ fact743 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic43 _ _ fact745 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2999 : Nonempty (sp28) := condition1312
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1330 : ¬(Finite (sp8)) :=
  propLogic43 _ _ fact747 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1331 : ¬(Countable (sp8)) :=
  propLogic43 _ _ fact749 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1332 : FirstCountableTopology (sp8) :=
  propLogic45 _ _ fact751 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1333 : SecondCountableTopology (sp8) :=
  propLogic45 _ _ fact753 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1334 : BaireSpace (sp8) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1335 : T0Space (sp8) :=
  propLogic45 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact849 («conditional_rule.closed-extension-t-d» (X := (sp34)))
private theorem fact1337 : ¬(T1Space (sp12)) :=
  have _h3016 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3019 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1339 : ¬(T2Space (sp12)) :=
  have _h3022 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1340 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact834 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact854 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact847 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ Shared00.fact818 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ Shared00.fact842 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact819 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact822 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic45 _ _ Shared00.fact831 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1348 : ¬(CompactSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact825 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1349 : LocallyCompactSpace (sp12) :=
  propLogic45 _ _ Shared00.fact840 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1350 : ¬(PrespectralSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact827 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1351 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact823 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ Shared00.fact841 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3051 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1354 : ¬(Finite (sp12)) :=
  propLogic43 _ _ Shared00.fact835 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1355 : ¬(Countable (sp12)) :=
  propLogic43 _ _ Shared00.fact832 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1356 : FirstCountableTopology (sp12) :=
  propLogic45 _ _ Shared00.fact838 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1357 : SecondCountableTopology (sp12) :=
  propLogic45 _ _ Shared00.fact843 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1358 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1359 : T0Space (sp12) :=
  propLogic45 _ _ Shared00.fact850 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1360 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ fact817 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ fact823 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1362 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1361 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1363 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic38 _ _ fact834 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1364 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1363 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1365 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1366 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3080 : Nonempty (sp34) := condition819
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp34)))
private theorem fact1367 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic40 _ _ fact1366 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1368 : ¬(T2Space (sp1)) :=
  propLogic19 _ _ _ fact1365 fact1367 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ fact824 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ fact825 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic40 _ _ fact826 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact827 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ fact828 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ fact829 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic37 _ _ fact830 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1376 : CompactSpace (sp1) :=
  propLogic37 _ _ fact831 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1377 : LocallyCompactSpace (sp1) :=
  propLogic37 _ _ fact832 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1378 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ fact833 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1379 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ fact835 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1380 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic19 _ _ _ fact1377 fact1378 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1381 : ¬(Finite (sp1)) :=
  propLogic38 _ _ fact837 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1382 : ¬(Countable (sp1)) :=
  propLogic38 _ _ fact838 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1383 : FirstCountableTopology (sp1) :=
  propLogic37 _ _ fact839 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1384 : SecondCountableTopology (sp1) :=
  propLogic37 _ _ fact840 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1385 : BaireSpace (sp1) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1386 : T0Space (sp1) :=
  propLogic37 _ _ fact842 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1387 : TopologyByExample.TDSpace (sp25) :=
  propLogic45 _ _ Shared03.fact695 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1388 : Nonempty (sp50) := by
  have h3124 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h3124
  have h3125 : Nonempty TopologyByExample.NatUpperSpace := condition580
  let : Nonempty TopologyByExample.NatUpperSpace := h3125
  have h3123 : Nonempty (sp50) := inferInstance
  exact h3123
private theorem fact1389 : ¬(T1Space (sp25)) :=
  have _h3126 : Nonempty (sp50) := condition1388
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h3129 : Nonempty (sp50) := condition1388
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1391 : ¬(T2Space (sp25)) :=
  have _h3132 : Nonempty (sp50) := condition1388
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1392 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact682 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1393 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact702 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1394 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact694 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1395 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic95 _ _ Shared03.fact661 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1396 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic96 _ _ _ Shared03.fact691 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1397 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact662 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1398 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact668 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1399 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic45 _ _ Shared03.fact676 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1400 : CompactSpace (sp25) :=
  propLogic45 _ _ Shared03.fact672 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1401 : LocallyCompactSpace (sp25) :=
  propLogic45 _ _ Shared03.fact689 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1402 : ¬(PrespectralSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact673 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1403 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic43 _ _ Shared03.fact670 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1404 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic43 _ _ fact581 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1405 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h3161 : Nonempty (sp50) := condition1388
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1406 : ¬(Finite (sp25)) :=
  propLogic43 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1407 : ¬(Countable (sp25)) :=
  propLogic43 _ _ Shared03.fact681 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1408 : FirstCountableTopology (sp25) :=
  propLogic45 _ _ Shared03.fact685 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1409 : SecondCountableTopology (sp25) :=
  propLogic45 _ _ fact589 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1410 : BaireSpace (sp25) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1411 : T0Space (sp25) :=
  propLogic45 _ _ Shared03.fact697 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1412 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic43 _ _ fact843 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1413 : Nonempty (sp30) := by
  have h3179 : Nonempty TopologyByExample.Telophase := condition7
  let : Nonempty TopologyByExample.Telophase := h3179
  have h3178 : Nonempty (sp30) := inferInstance
  exact h3178
private theorem fact1414 : ¬(T1Space (sp9)) :=
  have _h3180 : Nonempty (sp30) := condition1413
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1415 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h3183 : Nonempty (sp30) := condition1413
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1416 : ¬(T2Space (sp9)) :=
  have _h3186 : Nonempty (sp30) := condition1413
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1417 : TopologyByExample.DSpace (sp9) :=
  propLogic45 _ _ fact847 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1418 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic43 _ _ fact848 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1419 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic43 _ _ fact849 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1420 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic95 _ _ fact850 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1421 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic96 _ _ _ fact851 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1422 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic43 _ _ fact852 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1423 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic43 _ _ fact853 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1424 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic45 _ _ fact854 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1425 : CompactSpace (sp9) :=
  propLogic45 _ _ fact855 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1426 : LocallyCompactSpace (sp9) :=
  propLogic45 _ _ fact856 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1427 : ¬(PrespectralSpace (sp9)) :=
  propLogic43 _ _ fact857 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1428 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic43 _ _ fact858 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic43 _ _ fact859 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1430 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h3215 : Nonempty (sp30) := condition1413
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1431 : ¬(Finite (sp9)) :=
  propLogic43 _ _ fact861 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1432 : ¬(Countable (sp9)) :=
  propLogic43 _ _ fact862 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1433 : FirstCountableTopology (sp9) :=
  propLogic45 _ _ fact863 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1434 : SecondCountableTopology (sp9) :=
  propLogic45 _ _ fact864 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1435 : BaireSpace (sp9) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1436 : T0Space (sp9) :=
  propLogic45 _ _ fact866 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1437 : TopologyByExample.TDSpace (sp54) :=
  propLogic37 _ _ Shared03.fact666 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1438 : ¬(T1Space (sp54)) :=
  have _h3232 : Nonempty TopologyByExample.Telophase := condition7
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1439 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h3235 : Nonempty TopologyByExample.Telophase := condition7
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1440 : ¬(T2Space (sp54)) :=
  have _h3238 : Nonempty TopologyByExample.Telophase := condition7
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1441 : TopologyByExample.DSpace (sp54) :=
  propLogic37 _ _ Shared02.fact730 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1442 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic37 _ _ Shared02.fact1075 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1443 : TopologyByExample.SoberSpace (sp54) :=
  propLogic37 _ _ Shared02.fact745 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1444 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic38 _ _ Shared03.fact659 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1445 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic38 _ _ Shared03.fact690 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1446 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ Shared03.fact658 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1447 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ Shared03.fact667 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1448 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic37 _ _ Shared03.fact675 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1449 : CompactSpace (sp54) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1450 : LocallyCompactSpace (sp54) :=
  propLogic37 _ _ Shared03.fact674 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1451 : ¬(PrespectralSpace (sp54)) :=
  propLogic38 _ _ Shared03.fact657 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1452 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic38 _ _ Shared03.fact669 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1453 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic38 _ _ Shared02.fact1073 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1454 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3267 : Nonempty TopologyByExample.Telophase := condition7
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1455 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic25 _ _ _ Shared03.fact677 Shared03.fact679 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1456 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic13 _ _ _ Shared03.fact696 fact1455 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1457 : ¬(Finite (sp54)) :=
  propLogic38 _ _ fact1456 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1458 : ¬(Countable (sp54)) :=
  propLogic38 _ _ Shared03.fact680 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1459 : FirstCountableTopology (sp54) :=
  propLogic37 _ _ Shared03.fact684 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1460 : SecondCountableTopology (sp54) :=
  propLogic37 _ _ Shared03.fact683 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1461 : BaireSpace (sp54) :=
  propLogic37 _ _ Shared02.fact706 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1462 : T0Space (sp54) :=
  propLogic37 _ _ Shared03.fact696 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1463 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic43 _ _ fact1023 («conditional_rule.closed-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1464 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3290 : Nonempty (CofiniteTopology ℕ) := condition1311
  let : Nonempty (CofiniteTopology ℕ) := h3290
  have h3291 : Nonempty TopologyByExample.NatTopScottSpace := condition357
  let : Nonempty TopologyByExample.NatTopScottSpace := h3291
  have h3289 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3289
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1465 : Nonempty (sp27) := by
  have h3292 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1464
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3292
  have h3288 : Nonempty (sp27) := inferInstance
  exact h3288
private theorem fact1466 : ¬(T1Space (sp5)) :=
  have _h3293 : Nonempty (sp27) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact1467 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h3296 : Nonempty (sp27) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact1468 : ¬(T2Space (sp5)) :=
  have _h3299 : Nonempty (sp27) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact1469 : TopologyByExample.DSpace (sp5) :=
  propLogic45 _ _ fact1027 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1470 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic43 _ _ fact1028 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1471 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic43 _ _ fact1029 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1472 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic95 _ _ fact1030 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1473 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact1031 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1474 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic43 _ _ fact1032 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1475 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic43 _ _ fact1033 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1476 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic43 _ _ fact1034 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1477 : CompactSpace (sp5) :=
  propLogic45 _ _ fact1035 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1478 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic43 _ _ fact1036 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1479 : ¬(PrespectralSpace (sp5)) :=
  propLogic43 _ _ fact1037 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1480 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic45 _ _ fact1038 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1481 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic43 _ _ fact1039 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1482 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h3328 : Nonempty (sp27) := condition1465
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1483 : ¬(Finite (sp5)) :=
  propLogic43 _ _ fact1041 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1484 : Countable (sp5) :=
  propLogic45 _ _ fact1042 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1485 : FirstCountableTopology (sp5) :=
  propLogic45 _ _ fact1043 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1486 : SecondCountableTopology (sp5) :=
  propLogic45 _ _ fact1044 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1487 : BaireSpace (sp5) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1488 : T0Space (sp5) :=
  propLogic45 _ _ fact1046 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1489 : TopologyByExample.TDSpace (sp29) :=
  propLogic45 _ _ fact1047 («conditional_rule.closed-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1490 : Nonempty (sp56) := by
  have h3346 : Nonempty (CofiniteTopology ℕ) := condition1311
  let : Nonempty (CofiniteTopology ℕ) := h3346
  have h3345 : Nonempty (sp56) := inferInstance
  exact h3345
private theorem fact1491 : ¬(T1Space (sp29)) :=
  have _h3347 : Nonempty (sp56) := condition1490
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact1492 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3350 : Nonempty (sp56) := condition1490
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact1493 : ¬(T2Space (sp29)) :=
  have _h3353 : Nonempty (sp56) := condition1490
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact1494 : TopologyByExample.DSpace (sp29) :=
  propLogic45 _ _ fact1051 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact1495 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic43 _ _ fact1052 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact1496 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic43 _ _ fact1053 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact1497 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic95 _ _ fact1054 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact1498 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic96 _ _ _ fact1055 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact1499 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic43 _ _ fact1056 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic43 _ _ fact1057 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact1501 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic43 _ _ fact1058 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact1502 : CompactSpace (sp29) :=
  propLogic45 _ _ fact1059 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact1503 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic43 _ _ fact1060 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact1504 : ¬(PrespectralSpace (sp29)) :=
  propLogic43 _ _ fact1061 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact1505 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic45 _ _ fact1062 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact1506 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic43 _ _ fact1063 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3382 : Nonempty (sp56) := condition1490
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1508 : ¬(Finite (sp29)) :=
  propLogic43 _ _ fact1065 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact1509 : Countable (sp29) :=
  propLogic45 _ _ fact1066 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact1510 : FirstCountableTopology (sp29) :=
  propLogic45 _ _ fact1067 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact1511 : SecondCountableTopology (sp29) :=
  propLogic45 _ _ fact1068 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact1512 : BaireSpace (sp29) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact1513 : T0Space (sp29) :=
  propLogic45 _ _ fact1070 («conditional_rule.closed-extension-t0» (X := (sp56)))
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
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact691, Shared02.fact693, Shared02.fact685, Shared02.fact694, Shared02.fact682, Shared02.fact695, Shared02.fact690, Shared02.fact672, Shared02.fact688, Shared02.fact673, Shared02.fact675, Shared02.fact680, Shared02.fact678, Shared02.fact686, Shared02.fact679, Shared02.fact677, Shared02.fact676, Shared02.fact696, Shared02.fact683, Shared02.fact681, Shared02.fact684, Shared02.fact689, Shared02.fact674⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared02.fact691) (dec_false Shared02.fact693) (dec_false Shared02.fact685) (dec_false Shared02.fact694) (dec_false Shared02.fact682) (dec_false Shared02.fact695) (dec_false Shared02.fact690) (dec_false Shared02.fact672) (dec_false Shared02.fact688) (dec_false Shared02.fact673) (dec_false Shared02.fact675) (dec_true Shared02.fact680) (dec_true Shared02.fact678) (dec_true Shared02.fact686) (dec_true Shared02.fact679) (dec_true Shared02.fact677) (dec_true Shared02.fact676) (dec_false Shared02.fact696) (dec_false Shared02.fact683) (dec_false Shared02.fact681) (dec_false Shared02.fact684) (dec_false Shared02.fact689) (dec_false Shared02.fact674)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact692, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared02.fact567, Shared02.fact570, Shared02.fact560, Shared02.fact572, Shared02.fact553, Shared02.fact573, Shared02.fact566, Shared02.fact534, Shared02.fact563, Shared02.fact537, Shared02.fact539, Shared02.fact549, Shared02.fact544, Shared02.fact561, Shared02.fact546, Shared02.fact542, Shared02.fact541, Shared02.fact576, Shared02.fact557, Shared02.fact551, Shared02.fact558, Shared02.fact565, Shared02.fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared02.fact567) (dec_false Shared02.fact570) (dec_false Shared02.fact560) (dec_false Shared02.fact572) (dec_true Shared02.fact553) (dec_false Shared02.fact573) (dec_false Shared02.fact566) (dec_false Shared02.fact534) (dec_false Shared02.fact563) (dec_false Shared02.fact537) (dec_false Shared02.fact539) (dec_true Shared02.fact549) (dec_true Shared02.fact544) (dec_true Shared02.fact561) (dec_true Shared02.fact546) (dec_true Shared02.fact542) (dec_true Shared02.fact541) (dec_false Shared02.fact576) (dec_false Shared02.fact557) (dec_false Shared02.fact551) (dec_false Shared02.fact558) (dec_false Shared02.fact565) (dec_false Shared02.fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact568, realises124⟩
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
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact488, realises273⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact489, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact489) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_true fact510) (dec_false fact511) (dec_false fact512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact513, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_true fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_false fact527) (dec_false fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_true fact534) (dec_false fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact537, realises277⟩
-- 11111110000000010100100: rationals-times-discrete-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness322 : (TopologyByExample.TDSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T1Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.KCSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (T2Space (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.DSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.WellFilteredSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (TopologyByExample.SoberSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(AlexandrovDiscrete (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.BSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(LocallyCompactSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(PrespectralSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (TopologyByExample.CoherentSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℚ × WithDiscreteTopology ℝ))) ∧ (ZeroDimensionalSpace (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(Finite (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(Countable (ℚ × WithDiscreteTopology ℝ))) ∧ (FirstCountableTopology (ℚ × WithDiscreteTopology ℝ)) ∧ (¬(SecondCountableTopology (ℚ × WithDiscreteTopology ℝ))) ∧ (¬(BaireSpace (ℚ × WithDiscreteTopology ℝ))) := ⟨fact538, fact539, fact541, fact540, fact542, fact544, fact543, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises322 : Core.studyRow (ℚ × WithDiscreteTopology ℝ) = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  Core.mk_realises 1212543 (dec_true fact538) (dec_true fact539) (dec_true fact541) (dec_true fact540) (dec_true fact542) (dec_true fact544) (dec_true fact543) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_true fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow322 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1212543 : Nat).testBit i.val) :=
  ⟨(ℚ × WithDiscreteTopology ℝ), inferInstance, fact563, realises322⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact582, fact584, fact586, fact587, fact588, fact590, fact591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_true fact590) (dec_false fact591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact592, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact593, fact594, fact595, fact596, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact617, fact618, fact620, fact622, fact624, fact625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_false fact625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact627, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact645, fact647, fact649, fact651, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_true fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_false fact649) (dec_false fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact655, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact656, fact657, fact658, fact659, fact597, fact661, fact660, fact662, fact663, fact664, fact665, fact605, fact607, fact609, fact611, fact613, fact615, fact666, fact667, fact619, fact621, fact623, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659) (dec_true fact597) (dec_true fact661) (dec_true fact660) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact666) (dec_false fact667) (dec_false fact619) (dec_true fact621) (dec_true fact623) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact626, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact669, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact669) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_false fact692)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact693, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact694, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact694) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_false fact718)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact719, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact721, fact723, fact724, fact725, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact735, fact737, fact739, fact741, fact743, fact745, fact746, fact747, fact749, fact751, fact753, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact721) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact735) (dec_true fact737) (dec_false fact739) (dec_false fact741) (dec_false fact743) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact749) (dec_true fact751) (dec_true fact753) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact756, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact757, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact757) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact781, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact720, fact722, fact782, fact783, fact726, fact784, fact785, fact786, fact787, fact788, fact789, fact734, fact736, fact738, fact740, fact742, fact744, fact790, fact791, fact748, fact750, fact752, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact720) (dec_false fact722) (dec_false fact782) (dec_false fact783) (dec_true fact726) (dec_true fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact734) (dec_true fact736) (dec_false fact738) (dec_false fact740) (dec_false fact742) (dec_false fact744) (dec_false fact790) (dec_false fact791) (dec_false fact748) (dec_true fact750) (dec_true fact752) (dec_false fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact755, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared00.fact849, Shared00.fact852, Shared00.fact839, Shared00.fact853, Shared00.fact834, Shared00.fact854, Shared00.fact847, Shared00.fact818, Shared00.fact842, Shared00.fact819, Shared00.fact822, Shared00.fact831, Shared00.fact825, Shared00.fact840, Shared00.fact827, Shared00.fact823, Shared00.fact841, Shared00.fact855, Shared00.fact835, Shared00.fact832, Shared00.fact838, Shared00.fact843, Shared00.fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared00.fact849) (dec_false Shared00.fact852) (dec_false Shared00.fact839) (dec_false Shared00.fact853) (dec_false Shared00.fact834) (dec_false Shared00.fact854) (dec_false Shared00.fact847) (dec_false Shared00.fact818) (dec_false Shared00.fact842) (dec_false Shared00.fact819) (dec_false Shared00.fact822) (dec_true Shared00.fact831) (dec_false Shared00.fact825) (dec_true Shared00.fact840) (dec_false Shared00.fact827) (dec_false Shared00.fact823) (dec_false Shared00.fact841) (dec_false Shared00.fact855) (dec_false Shared00.fact835) (dec_false Shared00.fact832) (dec_true Shared00.fact838) (dec_true Shared00.fact843) (dec_false Shared00.fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared00.fact850, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_false fact805) (dec_true fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_true fact814) (dec_false fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact816, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact817, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact817) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830) (dec_true fact831) (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact842, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact695, Shared03.fact699, Shared03.fact688, Shared03.fact701, Shared03.fact682, Shared03.fact702, Shared03.fact694, Shared03.fact661, Shared03.fact691, Shared03.fact662, Shared03.fact668, Shared03.fact676, Shared03.fact672, Shared03.fact689, Shared03.fact673, Shared03.fact670, fact581, fact583, fact585, Shared03.fact681, Shared03.fact685, fact589, Shared03.fact664⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared03.fact695) (dec_false Shared03.fact699) (dec_false Shared03.fact688) (dec_false Shared03.fact701) (dec_false Shared03.fact682) (dec_false Shared03.fact702) (dec_false Shared03.fact694) (dec_false Shared03.fact661) (dec_false Shared03.fact691) (dec_false Shared03.fact662) (dec_false Shared03.fact668) (dec_true Shared03.fact676) (dec_true Shared03.fact672) (dec_true Shared03.fact689) (dec_false Shared03.fact673) (dec_false Shared03.fact670) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false Shared03.fact681) (dec_true Shared03.fact685) (dec_true fact589) (dec_false Shared03.fact664)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact697, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_true fact864) (dec_false fact865)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact866, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact867, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact867) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_true fact876) (dec_false fact877) (dec_true fact878) (dec_true fact879) (dec_true fact880) (dec_true fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_true fact889) (dec_false fact890)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact891, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact892, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact892) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_true fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact916, realises377⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared03.fact927, Shared02.fact837, Shared02.fact832, Shared02.fact838, Shared03.fact917, Shared03.fact924, Shared03.fact925, Shared03.fact899, Shared03.fact922, Shared03.fact902, Shared03.fact913, Shared03.fact915, Shared03.fact910, Shared03.fact914, Shared03.fact901, Shared03.fact907, Shared02.fact833, Shared02.fact839, Shared02.fact829, Shared03.fact898, Shared03.fact919, Shared03.fact897, Shared03.fact904⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared03.fact927) (dec_false Shared02.fact837) (dec_false Shared02.fact832) (dec_false Shared02.fact838) (dec_false Shared03.fact917) (dec_false Shared03.fact924) (dec_false Shared03.fact925) (dec_false Shared03.fact899) (dec_true Shared03.fact922) (dec_false Shared03.fact902) (dec_true Shared03.fact913) (dec_true Shared03.fact915) (dec_false Shared03.fact910) (dec_true Shared03.fact914) (dec_false Shared03.fact901) (dec_true Shared03.fact907) (dec_false Shared02.fact833) (dec_false Shared02.fact839) (dec_false Shared02.fact829) (dec_false Shared03.fact898) (dec_true Shared03.fact919) (dec_true Shared03.fact897) (dec_false Shared03.fact904)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared03.fact896, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_true fact930) (dec_false fact931) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_false fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact940, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact942, fact941, fact944, fact943, fact945, fact946, fact947, fact953, fact954, fact958, fact957, fact959, fact960, fact956, fact961, fact962, fact963, fact964, fact965, fact967, fact968, fact969, fact973⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact942) (dec_true fact941) (dec_true fact944) (dec_true fact943) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact953) (dec_false fact954) (dec_false fact958) (dec_false fact957) (dec_false fact959) (dec_false fact960) (dec_false fact956) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_true fact964) (dec_false fact965) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_false fact973)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact974, realises419⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact975, fact976, fact977, fact978, fact980, fact982, fact984, fact985, fact987, fact989, fact991, fact993, fact995, fact997, fact999, fact1001, fact1003, fact1004, fact1005, fact1007, fact1009, fact1011, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact980) (dec_false fact982) (dec_false fact984) (dec_false fact985) (dec_false fact987) (dec_false fact989) (dec_false fact991) (dec_false fact993) (dec_true fact995) (dec_false fact997) (dec_false fact999) (dec_true fact1001) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_true fact1007) (dec_true fact1009) (dec_true fact1011) (dec_false fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1015, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1016, fact1017, fact1018, fact1019, fact979, fact981, fact983, fact1020, fact986, fact988, fact990, fact992, fact994, fact996, fact998, fact1000, fact1002, fact1021, fact1022, fact1006, fact1008, fact1010, fact1012⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact979) (dec_false fact981) (dec_false fact983) (dec_false fact1020) (dec_false fact986) (dec_false fact988) (dec_false fact990) (dec_false fact992) (dec_true fact994) (dec_false fact996) (dec_false fact998) (dec_true fact1000) (dec_false fact1002) (dec_false fact1021) (dec_false fact1022) (dec_true fact1006) (dec_true fact1008) (dec_true fact1010) (dec_false fact1012)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1014, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1043) (dec_true fact1044) (dec_false fact1045)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1046, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_true fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_true fact1066) (dec_true fact1067) (dec_true fact1068) (dec_false fact1069)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1070, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_true fact1090) (dec_true fact1091) (dec_true fact1092) (dec_false fact1093)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1094, realises466⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact1095, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact1095) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact1119, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_true fact1131) (dec_true fact1132) (dec_true fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1143, realises539⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact871, Shared00.fact874, Shared00.fact868, Shared00.fact876, Shared00.fact865, Shared00.fact877, Shared00.fact870, fact9, fact11, fact13, fact15, fact47, fact1144, fact50, fact20, Shared00.fact860, fact23, fact25, fact27, Shared00.fact862, fact30, fact32, Shared00.fact858⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared00.fact871) (dec_false Shared00.fact874) (dec_false Shared00.fact868) (dec_false Shared00.fact876) (dec_true Shared00.fact865) (dec_true Shared00.fact877) (dec_true Shared00.fact870) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact47) (dec_true fact1144) (dec_true fact50) (dec_false fact20) (dec_false Shared00.fact860) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false Shared00.fact862) (dec_false fact30) (dec_false fact32) (dec_true Shared00.fact858)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact873, realises544⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1145, fact1146, fact1148, fact1149, fact1150, fact1152, fact1151, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact1145) (dec_true fact1146) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1152) (dec_true fact1151) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1169, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1193, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact801, Shared00.fact809, Shared00.fact796, Shared00.fact811, Shared00.fact792, Shared00.fact812, Shared00.fact800, fact1195, fact1196, fact1197, fact1198, Shared00.fact790, fact1199, Shared00.fact797, Shared00.fact787, Shared00.fact783, fact1200, Shared00.fact816, fact1201, fact1202, Shared00.fact794, fact1203, Shared00.fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared00.fact801) (dec_false Shared00.fact809) (dec_false Shared00.fact796) (dec_false Shared00.fact811) (dec_true Shared00.fact792) (dec_true Shared00.fact812) (dec_true Shared00.fact800) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true Shared00.fact790) (dec_true fact1199) (dec_true Shared00.fact797) (dec_true Shared00.fact787) (dec_false Shared00.fact783) (dec_false fact1200) (dec_false Shared00.fact816) (dec_false fact1201) (dec_false fact1202) (dec_false Shared00.fact794) (dec_false fact1203) (dec_true Shared00.fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact803, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1204, fact1205, fact1206, fact1207, fact1208, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1222, fact1224, fact1225, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_true fact1211) (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1222) (dec_false fact1224) (dec_false fact1225) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1232, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1256, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact516, Shared02.fact519, Shared02.fact510, Shared02.fact521, Shared02.fact504, Shared02.fact522, Shared02.fact514, Shared02.fact484, Shared02.fact512, Shared02.fact487, Shared02.fact494, Shared02.fact501, Shared02.fact498, Shared02.fact511, Shared02.fact499, Shared02.fact496, Shared02.fact495, Shared02.fact529, Shared02.fact507, Shared02.fact503, Shared02.fact508, Shared02.fact513, Shared02.fact493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared02.fact516) (dec_false Shared02.fact519) (dec_false Shared02.fact510) (dec_false Shared02.fact521) (dec_false Shared02.fact504) (dec_false Shared02.fact522) (dec_false Shared02.fact514) (dec_false Shared02.fact484) (dec_false Shared02.fact512) (dec_false Shared02.fact487) (dec_false Shared02.fact494) (dec_true Shared02.fact501) (dec_true Shared02.fact498) (dec_true Shared02.fact511) (dec_true Shared02.fact499) (dec_true Shared02.fact496) (dec_true Shared02.fact495) (dec_false Shared02.fact529) (dec_false Shared02.fact507) (dec_false Shared02.fact503) (dec_false Shared02.fact508) (dec_false Shared02.fact513) (dec_true Shared02.fact493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact518, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared02.fact515, Shared02.fact569, Shared01.fact736, Shared01.fact741, Shared02.fact552, Shared02.fact492, Shared02.fact491, Shared02.fact482, Shared02.fact687, Shared02.fact486, Shared02.fact485, Shared02.fact500, Shared02.fact497, Shared02.fact490, Shared02.fact489, Shared01.fact725, Shared02.fact488, Shared01.fact743, Shared01.fact735, Shared02.fact550, Shared02.fact481, Shared02.fact564, Shared01.fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared02.fact515) (dec_false Shared02.fact569) (dec_false Shared01.fact736) (dec_false Shared01.fact741) (dec_true Shared02.fact552) (dec_true Shared02.fact492) (dec_true Shared02.fact491) (dec_false Shared02.fact482) (dec_false Shared02.fact687) (dec_false Shared02.fact486) (dec_false Shared02.fact485) (dec_true Shared02.fact500) (dec_true Shared02.fact497) (dec_true Shared02.fact490) (dec_true Shared02.fact489) (dec_true Shared01.fact725) (dec_true Shared02.fact488) (dec_false Shared01.fact743) (dec_false Shared01.fact735) (dec_false Shared02.fact550) (dec_false Shared02.fact481) (dec_false Shared02.fact564) (dec_true Shared01.fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared02.fact517, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared03.fact936, Shared03.fact935, fact1209, Shared03.fact934, Shared03.fact954, fact1210, Shared03.fact957, Shared03.fact932, Shared03.fact955, Shared03.fact938, Shared03.fact937, Shared03.fact950, Shared03.fact943, Shared03.fact948, Shared03.fact949, fact1221, fact1223, Shared03.fact946, fact1226, Shared03.fact953, Shared03.fact931, Shared03.fact956, Shared03.fact940⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared03.fact936) (dec_true Shared03.fact935) (dec_true fact1209) (dec_true Shared03.fact934) (dec_true Shared03.fact954) (dec_true fact1210) (dec_true Shared03.fact957) (dec_false Shared03.fact932) (dec_false Shared03.fact955) (dec_false Shared03.fact938) (dec_false Shared03.fact937) (dec_true Shared03.fact950) (dec_false Shared03.fact943) (dec_true Shared03.fact948) (dec_true Shared03.fact949) (dec_true fact1221) (dec_false fact1223) (dec_true Shared03.fact946) (dec_false fact1226) (dec_false Shared03.fact953) (dec_false Shared03.fact931) (dec_false Shared03.fact956) (dec_true Shared03.fact940)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared03.fact958, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1280, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1281, fact1282, fact1284, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1283, fact1300, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1281) (dec_false fact1282) (dec_false fact1284) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1283) (dec_false fact1300) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_true fact1307) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1309, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1310, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1310) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_true fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1335, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1359, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1360, fact1362, fact1364, fact1368, fact1361, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1363, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1360) (dec_false fact1362) (dec_false fact1364) (dec_false fact1368) (dec_false fact1361) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_true fact1376) (dec_true fact1377) (dec_false fact1378) (dec_false fact1363) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_true fact1383) (dec_true fact1384) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1386, realises915⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1387, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1387) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_true fact1409) (dec_true fact1410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1411, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1412, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1412) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_true fact1425) (dec_true fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_true fact1434) (dec_true fact1435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1436, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared02.fact747, Shared02.fact751, Shared02.fact740, Shared02.fact753, Shared02.fact731, Shared02.fact754, Shared02.fact746, Shared02.fact702, Shared02.fact743, Shared02.fact705, Shared02.fact718, Shared02.fact729, Shared02.fact724, Shared02.fact741, Shared02.fact725, Shared02.fact720, fact644, fact646, fact648, fact650, Shared02.fact737, Shared02.fact744, Shared02.fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared02.fact747) (dec_false Shared02.fact751) (dec_false Shared02.fact740) (dec_false Shared02.fact753) (dec_true Shared02.fact731) (dec_true Shared02.fact754) (dec_true Shared02.fact746) (dec_false Shared02.fact702) (dec_false Shared02.fact743) (dec_false Shared02.fact705) (dec_false Shared02.fact718) (dec_true Shared02.fact729) (dec_true Shared02.fact724) (dec_true Shared02.fact741) (dec_false Shared02.fact725) (dec_false Shared02.fact720) (dec_false fact644) (dec_false fact646) (dec_false fact648) (dec_false fact650) (dec_true Shared02.fact737) (dec_true Shared02.fact744) (dec_true Shared02.fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared02.fact749, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1457, fact1458, fact1459, fact1460, fact1461⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_true fact1442) (dec_true fact1443) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_true fact1460) (dec_true fact1461)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1462, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared03.fact666, Shared03.fact665, Shared02.fact1072, Shared02.fact1074, Shared02.fact730, Shared02.fact1075, Shared02.fact745, Shared03.fact659, Shared03.fact690, Shared03.fact658, Shared03.fact667, Shared03.fact675, Shared03.fact671, Shared03.fact674, Shared03.fact657, Shared03.fact669, Shared02.fact1073, Shared02.fact1076, fact1456, Shared03.fact680, Shared03.fact684, Shared03.fact683, Shared02.fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared03.fact666) (dec_true Shared03.fact665) (dec_false Shared02.fact1072) (dec_false Shared02.fact1074) (dec_true Shared02.fact730) (dec_true Shared02.fact1075) (dec_true Shared02.fact745) (dec_false Shared03.fact659) (dec_false Shared03.fact690) (dec_false Shared03.fact658) (dec_false Shared03.fact667) (dec_true Shared03.fact675) (dec_true Shared03.fact671) (dec_true Shared03.fact674) (dec_false Shared03.fact657) (dec_false Shared03.fact669) (dec_false Shared02.fact1073) (dec_false Shared02.fact1076) (dec_false fact1456) (dec_false Shared03.fact680) (dec_true Shared03.fact684) (dec_true Shared03.fact683) (dec_true Shared02.fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared03.fact696, realises921⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1463, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1463) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_true fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1488, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1489, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1489) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1513, realises1068⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
